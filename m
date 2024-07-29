From: "Martin-Lndbl" <Martin-Lndbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amdgpu - radv is not a conformant Vulkan implementation,testing use only.
Date: Mon, 29 Jul 2024 16:58:53 +0000
Message-ID: <330899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330899
X-GitHub-Login: Martin-Lndbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Vulkan drivers for my AMD R9 390 aren't working.  `vulkaninfo` finds my graphics card but prints following warnings:
```console
WARNING: [Loader Message] Code 0 : terminator_CreateInstance: Received return code -3 from call to vkCreateInstance in ICD /nix/store/wis0bx9jxzcklxpmh1lhsg325g70wxns-mesa-24.1.2-drivers/lib/libvulkan_dzn.so. Skipping this driver.
WARNING: [Loader Message] Code 0 : terminator_CreateInstance: Received return code -3 from call to vkCreateInstance in ICD /nix/store/wis0bx9jxzcklxpmh1lhsg325g70wxns-mesa-24.1.2-drivers/lib/libvulkan_virtio.so. Skipping this driver.
WARNING: radv is not a conformant Vulkan implementation, testing use only.
vulkan: No DRI3 support detected - required for presentation
Note: you can probably enable DRI3 in your Xorg config
...

Instance Layers: count = 3
--------------------------
VK_LAYER_INTEL_nullhw       INTEL NULL HW                1.1.73   version 1
VK_LAYER_MESA_device_select Linux device selection layer 1.3.211  version 1
VK_LAYER_MESA_overlay       Mesa Overlay layer           1.3.211  version 1

Devices:
========
GPU0:
	apiVersion         = 1.3.278
	driverVersion      = 24.1.2
	vendorID           = 0x1002
	deviceID           = 0x67b1
	deviceType         = PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
	deviceName         = AMD Radeon R9 390 Series (RADV HAWAII)
	driverID           = DRIVER_ID_MESA_RADV
	driverName         = radv
	driverInfo         = Mesa 24.1.2
	conformanceVersion = 0.0.0.0
	deviceUUID         = 00000000-0100-0000-0000-000000000000
	driverUUID         = 414d442d-4d45-5341-2d44-525600000000
GPU1:
	apiVersion         = 1.3.278
	driverVersion      = 0.0.1
	vendorID           = 0x10005
	deviceID           = 0x0000
	deviceType         = PHYSICAL_DEVICE_TYPE_CPU
	deviceName         = llvmpipe (LLVM 17.0.6, 256 bits)
	driverID           = DRIVER_ID_MESA_LLVMPIPE
	driverName         = llvmpipe
	driverInfo         = Mesa 24.1.2 (LLVM 17.0.6)
	conformanceVersion = 1.3.1.1
	deviceUUID         = 6d657361-3234-2e31-2e32-000000000000
	driverUUID         = 6c6c766d-7069-7065-5555-494400000000
```
I didn't notice until I tried running godot4 again after 6 months (it was working then). Now it wasn't able to use my graphics card, due to following warnings:
```console
WARNING: GENERAL - Message Id Number: 0 | Message Id Name: Loader Message
	terminator_CreateInstance: Failed to CreateInstance in ICD 4.  Skipping ICD.
	Objects - 1
		Object[0] - VK_OBJECT_TYPE_INSTANCE, Handle 144507584
     at: _debug_messenger_callback (drivers/vulkan/vulkan_context.cpp:264)
WARNING: GENERAL - Message Id Number: 0 | Message Id Name: Loader Message
	terminator_CreateInstance: Failed to CreateInstance in ICD 6.  Skipping ICD.
	Objects - 1
		Object[0] - VK_OBJECT_TYPE_INSTANCE, Handle 144507584
     at: _debug_messenger_callback (drivers/vulkan/vulkan_context.cpp:264)
WARNING: radv is not a conformant Vulkan implementation, testing use only.
Vulkan devices:
vulkan: No DRI3 support detected - required for presentation
Note: you can probably enable DRI3 in your Xorg config
  #0: AMD AMD Radeon R9 390 Series (RADV HAWAII) - Unsupported, Discrete
  #1: Unknown llvmpipe (LLVM 17.0.6, 256 bits) - Supported, CPU
```
As far as I know, xwayland enforces DRI3, but I also tried setting it "the X way" in `/etc/X11/xorg.conf.d/20-amdgpu.conf` without any effect.

### Steps To Reproduce
1. Setup
 * CPU: Intel Xeon E3-1231 v3 (has no internal graphics card)
 * Graphics card: AMD Radeon R9 390 Series (RADV HAWAII)
 * Hyprland
2. Run `vulkaninfo --summary`

### Additional context
* Im using wayland + Hyprland
* Parts of my nixos config, that could be relevant:
```nix
 boot.initrd.kernelModules = [ "amdgpu" ];
 boot.kernelParams = [ "radeon.cik_support=0" "amdgpu.cik_support=1" ];
 hardware = {
    graphics = {
      enable = true;
      enable32Bit = true;
    };
  };

```
Edit: Removing the `boot.kernelParams` results in vulkaninfo not finding the graphics card and printing following error:
```console
ERROR: [../src/amd/vulkan/radv_physical_device.c:1944] Code 0 : Device '/dev/dri/renderD128' is not using the AMDGPU kernel driver: Invalid argument (VK_ERROR_INCOMPATIBLE_DRIVER)
```### Notify maintainers

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.42, NixOS, 24.11 (Vicuna), 24.11.20240727.b73c222`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/qxf6anli54ij0q1sdlnlgx9hyl658a4v-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330899
