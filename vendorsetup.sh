#!/bin/bash
#Vendor Setup Script
echo "Setting up repositories for Redmi 12 5G / Poco M6 Pro 5G (sky)..."

# Clone the kernel source
echo "Cloning kernel repository..."
git clone https://github.com/BlissRoms-Devices/android_kernel_xiaomi_sky.git -b waterlily device/xiaomi/sky-kernel

# Clone the vendor source
echo "Cloning vendor repository..."
git clone https://github.com/xiaomi-sm4450-sky/vendor-transition.git -b 16.0 vendor/xiaomi/sky

# Clone the firmware source
echo "Cloning firmware repository..."
git clone https://github.com/xiaomi-sm4450-sky/android_vendor_xiaomi_sky-firmware.git -b OS2.0.9.0.VMWEUXM vendor/xiaomi/sky-firmware

# Clone the dolby repository
echo "Cloning dolby hardware repository..."
git clone https://github.com/xiaomi-sm4450-sky/hardware_dolby.git -b 16 hardware/dolby

# Clone the hardware repository
echo "Cloning hardware repository..."
git clone https://github.com/Evolution-X-Devices/hardware_xiaomi.git -b bka hardware/xiaomi
rm -rf hardware/xiaomi/dolby

echo "Setup complete. Repositories are ready."

echo "-> Checking for frameworks/native patches to apply..."
SCRIPTS_ROOT="$(realpath device/xiaomi/sky)"
if ! grep -q "kMaxPasses = 3" "frameworks/native/libs/renderengine/skia/filters/KawaseBlurFilter.h"; then
  (
    cd "frameworks/native"
    git am -3 "$SCRIPTS_ROOT/patches/frameworks/native/0001-blur-Fast-Hybrid-Kawase-blur-for-low-end-devices.patch"
  )
fi

echo "Completed, proceeding to lunch"