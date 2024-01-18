From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg: enable vulkan video by default
Date: Thu, 18 Jan 2024 10:15:35 +0000
Message-ID: <281631.c1898185795@nixpkgs.nixlore.dev>
In-Reply-To: <281631@nixpkgs.nixlore.dev>
References: <281631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281631#issuecomment-1898185795
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> $ vulkaninfo --summary
> WARNING: [Loader Message] Code 0 : terminator_CreateInstance: Failed to CreateInstance in ICD 0.  Skipping ICD.
> WARNING: [Loader Message] Code 0 : terminator_CreateInstance: Failed to CreateInstance in ICD 5.  Skipping ICD.
> ==========
> VULKANINFO
> ==========
> 
> Vulkan Instance Version: 1.3.268
> 
> 
> Instance Extensions: count = 23
> -------------------------------
> VK_EXT_acquire_drm_display             : extension revision 1
> VK_EXT_acquire_xlib_display            : extension revision 1
> VK_EXT_debug_report                    : extension revision 10
> VK_EXT_debug_utils                     : extension revision 2
> VK_EXT_direct_mode_display             : extension revision 1
> VK_EXT_display_surface_counter         : extension revision 1
> VK_EXT_surface_maintenance1            : extension revision 1
> VK_EXT_swapchain_colorspace            : extension revision 4
> VK_KHR_device_group_creation           : extension revision 1
> VK_KHR_display                         : extension revision 23
> VK_KHR_external_fence_capabilities     : extension revision 1
> VK_KHR_external_memory_capabilities    : extension revision 1
> VK_KHR_external_semaphore_capabilities : extension revision 1
> VK_KHR_get_display_properties2         : extension revision 1
> VK_KHR_get_physical_device_properties2 : extension revision 2
> VK_KHR_get_surface_capabilities2       : extension revision 1
> VK_KHR_portability_enumeration         : extension revision 1
> VK_KHR_surface                         : extension revision 25
> VK_KHR_surface_protected_capabilities  : extension revision 1
> VK_KHR_wayland_surface                 : extension revision 6
> VK_KHR_xcb_surface                     : extension revision 6
> VK_KHR_xlib_surface                    : extension revision 6
> VK_LUNARG_direct_driver_loading        : extension revision 1
> 
> Instance Layers: count = 15
> ---------------------------
> VK_LAYER_INTEL_nullhw               INTEL NULL HW                 1.1.73   version 1
> VK_LAYER_MANGOAPP_overlay           Mangoapp Layer                1.3.0    version 1
> VK_LAYER_MANGOAPP_overlay           Mangoapp Layer                1.3.0    version 1
> VK_LAYER_MANGOHUD_overlay_32_x86    Vulkan Hud Overlay            1.3.0    version 1
> VK_LAYER_MANGOHUD_overlay_64_x86_64 Vulkan Hud Overlay            1.3.0    version 1
> VK_LAYER_MESA_device_select         Linux device selection layer  1.3.211  version 1
> VK_LAYER_MESA_overlay               Mesa Overlay layer            1.3.211  version 1
> VK_LAYER_OBS_vkcapture_32           OBS Linux game capture        1.3.268  version 1
> VK_LAYER_OBS_vkcapture_64           OBS Linux game capture        1.3.268  version 1
> VK_LAYER_TORKEL104_libstrangle      Libstrangle framerate limiter 1.1.125  version 1
> VK_LAYER_TORKEL104_libstrangle      Libstrangle framerate limiter 1.1.125  version 1
> VK_LAYER_VALVE_steam_fossilize_32   Steam Pipeline Caching Layer  1.3.207  version 1
> VK_LAYER_VALVE_steam_fossilize_64   Steam Pipeline Caching Layer  1.3.207  version 1
> VK_LAYER_VALVE_steam_overlay_32     Steam Overlay Layer           1.3.207  version 1
> VK_LAYER_VALVE_steam_overlay_64     Steam Overlay Layer           1.3.207  version 1
> 
> Devices:
> ========
> GPU0:
>         apiVersion         = 1.3.267
>         driverVersion      = 23.3.3
>         vendorID           = 0x1002
>         deviceID           = 0x73bf
>         deviceType         = PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
>         deviceName         = AMD Radeon RX 6800 XT (RADV NAVI21)
>         driverID           = DRIVER_ID_MESA_RADV
>         driverName         = radv
>         driverInfo         = Mesa 23.3.3
>         conformanceVersion = 1.3.0.0
>         deviceUUID         = 00000000-0300-0000-0000-000000000000
>         driverUUID         = 414d442d-4d45-5341-2d44-525600000000
> GPU1:
>         apiVersion         = 1.3.267
>         driverVersion      = 23.3.3
>         vendorID           = 0x1002
>         deviceID           = 0x164e
>         deviceType         = PHYSICAL_DEVICE_TYPE_INTEGRATED_GPU
>         deviceName         = AMD Radeon Graphics (RADV RAPHAEL_MENDOCINO)
>         driverID           = DRIVER_ID_MESA_RADV
>         driverName         = radv
>         driverInfo         = Mesa 23.3.3
>         conformanceVersion = 1.3.0.0
>         deviceUUID         = 00000000-1100-0000-0000-000000000000
>         driverUUID         = 414d442d-4d45-5341-2d44-525600000000
> GPU2:
>         apiVersion         = 1.3.267
>         driverVersion      = 0.0.1
>         vendorID           = 0x10005
>         deviceID           = 0x0000
>         deviceType         = PHYSICAL_DEVICE_TYPE_CPU
>         deviceName         = llvmpipe (LLVM 16.0.6, 256 bits)
>         driverID           = DRIVER_ID_MESA_LLVMPIPE
>         driverName         = llvmpipe
>         driverInfo         = Mesa 23.3.3 (LLVM 16.0.6)
>         conformanceVersion = 1.3.1.1
>         deviceUUID         = 6d657361-3233-2e33-2e33-000000000000
>         driverUUID         = 6c6c766d-7069-7065-5555-494400000000
> ```

Perhaps try with "vulkan=vk:1" or "vulkan=vk:2".
