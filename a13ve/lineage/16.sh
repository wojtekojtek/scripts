#!/bin/bash
# Build LineageOS for a13ve (Samsung A13 4G)

# Clean
echo "-> Cleaning up"
rm -rf out
rm -rf device/samsung/a13ve
rm -rf device/samsung/a13ve-kernel
rm -rf kernel/samsung/a13ve
rm -rf vendor/samsung/a13ve
rm -rf hardware/samsung
rm -rf hardware/mediatek
rm -rf device/mediatek/sepolicy_vndr
rm -rf prebuilts/clang/host/linux-x86/clang-r383902
rm -rf packages/apps/RevampedFMRadio

# Clone trees
echo "-> Cloning trees"
git clone https://github.com/wojtekojtek/android_device_samsung_a13ve -b lineage-23.2 device/samsung/a13ve
#git clone https://github.com/wojtekojtek/device_samsung_a13ve-kernel device/samsung/a13ve-kernel
git clone https://github.com/wojtekojtek/A137f kernel/samsung/a13ve
git clone https://github.com/wojtekojtek/proprietary_vendor_samsung_a13ve -b lineage-23.2 vendor/samsung/a13ve
git clone https://github.com/LineageOS/android_hardware_samsung -b lineage-23.2 hardware/samsung
git clone https://github.com/LineageOS/android_hardware_samsung_nfc -b lineage-23.2 hardware/samsung/nfc
git clone https://github.com/LineageOS/android_hardware_mediatek -b lineage-23.2 hardware/mediatek
git clone https://github.com/LineageOS/android_device_mediatek_sepolicy_vndr -b lineage-23.2 device/mediatek/sepolicy_vndr
git clone https://github.com/A325F/android_prebuilts_clang_host_linux-x86_clang-6443078 prebuilts/clang/host/linux-x86/clang-r383902
git clone https://github.com/wojtekojtek/RevampedFMRadio.git -b mtk packages/apps/RevampedFMRadio

# Build
echo "-> Build started!"
source build/envsetup.sh
lunch lineage_a13ve-ap3a-eng
mka bacon
