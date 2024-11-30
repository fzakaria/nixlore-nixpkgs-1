From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Sat, 30 Nov 2024 16:17:49 +0000
Message-ID: <350069.c2509022276@nixpkgs.nixlore.dev>
In-Reply-To: <350069@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#issuecomment-2509022276
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Deleted previous reply but in fact. it's not working correctly now, can't get Beat Saber to launch 😬

Ah, I had the launch command set wrong for Beat Saber! 😅 


> That's the log I could find on my system at least. 🤔 Im gonna see if I run into the same issue if I go back to wivrn 0.19

**Now** confirming that NVENC works still on 0.19; so nothing in nixpkgs changed to break that. @PassiveLemon 

Edit: also logs for the service while I ran it
```
Nov 30 10:10:42 ryzennova systemd[1979]: Started WiVRn XR runtime service.
Nov 30 10:10:42 ryzennova wivrn-server[2331349]: WiVRn v0.0.0 starting
Nov 30 10:10:42 ryzennova wivrn-server[2331349]: For Steam games, set command to PRESSURE_VESSEL_FILESYSTEMS_RW=$XDG_RUNTIME_DIR/wivrn_comp_ipc %command%
Nov 30 10:10:43 ryzennova wivrn-server[2331349]: Service published: ryzennova
Nov 30 10:11:15 ryzennova wivrn-server[2331349]: Failed to issue method call: Unit wivrn-application.service not loaded.
Nov 30 10:11:15 ryzennova wivrn-server[2331349]: Server started, PID 2332243
Nov 30 10:11:15 ryzennova wivrn-server[2332243]: XRT_JSON_LOG=FALSE (nil)
Nov 30 10:11:15 ryzennova wivrn-server[2332243]: IPC_LOG=info (nil)
Nov 30 10:11:15 ryzennova wivrn-server[2332243]:  INFO [ipc_server_main]  'HEAD-HASH-NOTFOUND' starting up...
Nov 30 10:11:15 ryzennova wivrn-server[2332243]: IPC_EXIT_ON_DISCONNECT=FALSE (off)
Nov 30 10:11:15 ryzennova wivrn-server[2332243]: XRT_LOG=warn (nil)
Nov 30 10:11:16 ryzennova wivrn-server[2331349]: Client exited, exit status 0
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [comp_main_create_system_compositor] Doing init 0x56365736a860
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: XRT_COMPOSITOR_DEFAULT_FRAMERATE=60 (nil)
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: XRT_COMPOSITOR_COMPUTE=TRUE (1)
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: XRT_DISTORTION_MIP_LEVELS=0 (0)
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: XRT_COMPOSITOR_XCB_DISPLAY=-1 (nil)
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: XRT_COMPOSITOR_XCB_FULLSCREEN=FALSE (nil)
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: XRT_COMPOSITOR_LOG=debug (debug)
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: XRT_COMPOSITOR_PRINT_MODES=FALSE (nil)
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: XRT_COMPOSITOR_FORCE_GPU_INDEX=-1 (nil)
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: XRT_COMPOSITOR_FORCE_CLIENT_GPU_INDEX=-1 (nil)
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: XRT_COMPOSITOR_DESIRED_MODE=-1 (nil)
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: XRT_COMPOSITOR_SCALE_PERCENTAGE=100 (100)
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: XRT_COMPOSITOR_FORCE_NVIDIA_DISPLAY=(null) (nil)
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: XRT_COMPOSITOR_FORCE_NVIDIA=FALSE (nil)
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: XRT_COMPOSITOR_FORCE_VK_DISPLAY=-1 (nil)
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: XRT_COMPOSITOR_FORCE_RANDR=FALSE (nil)
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: XRT_COMPOSITOR_FORCE_WAYLAND_DIRECT=FALSE (nil)
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: XRT_COMPOSITOR_FORCE_XCB=FALSE (nil)
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: XRT_COMPOSITOR_FORCE_WAYLAND=FALSE (nil)
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:  WARN [compositor_check_and_prepare_xdev] Had to fill in meshuv on xdev 'WiVRn HMD', this should be done in the driver.
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: XRT_COMPOSITOR_DISABLE_DEFERRED=FALSE (nil)
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [compositor_try_window] Target backend (null) initialized!
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [vk_build_instance_extensions] Using optional instance ext VK_EXT_swapchain_colorspace
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [should_skip_optional_instance_ext] Skipping optional instance extension VK_EXT_display_surface_counter because VK_KHR_display is not enabled
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [select_physical_device] Choosing Vulkan device index
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [select_physical_device] Available GPUs
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [vk_print_device_info] GPU index 0
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         name: NVIDIA GeForce RTX 2060
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         vendor: 0x10de
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         product: 0x1f08
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         apiVersion: 1.3.289
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         driverVersion: 0x8d4e4040
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [vk_print_device_info] GPU index 1
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         name: llvmpipe (LLVM 18.1.8, 256 bits)
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         vendor: 0x10005
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         product: 0x0000
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_CPU
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         apiVersion: 1.3.289
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         driverVersion: 0x00000001
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [vk_print_device_info] Selected GPU: 0
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         name: NVIDIA GeForce RTX 2060
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         vendor: 0x10de
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         product: 0x1f08
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         apiVersion: 1.3.289
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         driverVersion: 0x8d4e4040
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using required device ext VK_KHR_swapchain
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using required device ext VK_KHR_dedicated_allocation
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_fence
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_memory
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_semaphore
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using required device ext VK_KHR_get_memory_requirements2
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_memory_fd
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] NOT using optional device ext VK_GOOGLE_display_timing
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_global_priority
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_external_semaphore_fd
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_external_fence_fd
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_format_feature_flags2
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_global_priority
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_image_format_list
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_maintenance1
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_maintenance2
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_timeline_semaphore
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_calibrated_timestamps
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_robustness2
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [should_skip_optional_device_ext] Skipping optional instance extension VK_EXT_display_control because VK_EXT_display_surface_counter instance ext is not enabled
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_synchronization2
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_external_memory_dma_buf
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_image_drm_format_modifier
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [filter_device_features] Features:
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         null_descriptor: 1
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         shader_image_gather_extended: 1
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         shader_storage_image_write_without_format: 1
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         timeline_semaphore: 1
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         synchronization_2: 1
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [vk_create_device] vkCreateDevice: VK_ERROR_NOT_PERMITTED_KHR (-1000174001)
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [vk_create_device] Is CAP_SYS_NICE set? Try: sudo setcap cap_sys_nice+ep monado-service
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [select_physical_device] Choosing Vulkan device index
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [select_physical_device] Available GPUs
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [vk_print_device_info] GPU index 0
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         name: NVIDIA GeForce RTX 2060
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         vendor: 0x10de
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         product: 0x1f08
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         apiVersion: 1.3.289
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         driverVersion: 0x8d4e4040
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [vk_print_device_info] GPU index 1
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         name: llvmpipe (LLVM 18.1.8, 256 bits)
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         vendor: 0x10005
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         product: 0x0000
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_CPU
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         apiVersion: 1.3.289
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         driverVersion: 0x00000001
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [vk_print_device_info] Selected GPU: 0
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         name: NVIDIA GeForce RTX 2060
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         vendor: 0x10de
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         product: 0x1f08
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         apiVersion: 1.3.289
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         driverVersion: 0x8d4e4040
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using required device ext VK_KHR_swapchain
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using required device ext VK_KHR_dedicated_allocation
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_fence
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_memory
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_semaphore
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using required device ext VK_KHR_get_memory_requirements2
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_memory_fd
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] NOT using optional device ext VK_GOOGLE_display_timing
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_global_priority
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_external_semaphore_fd
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_external_fence_fd
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_format_feature_flags2
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_global_priority
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_image_format_list
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_maintenance1
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_maintenance2
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_timeline_semaphore
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_calibrated_timestamps
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_robustness2
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [should_skip_optional_device_ext] Skipping optional instance extension VK_EXT_display_control because VK_EXT_display_surface_counter instance ext is not enabled
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_synchronization2
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_external_memory_dma_buf
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_image_drm_format_modifier
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [filter_device_features] Features:
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         null_descriptor: 1
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         shader_image_gather_extended: 1
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         shader_storage_image_write_without_format: 1
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         timeline_semaphore: 1
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         synchronization_2: 1
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [vk_create_device] vkCreateDevice: VK_ERROR_NOT_PERMITTED_KHR (-1000174001)
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [vk_create_device] Is CAP_SYS_NICE set? Try: sudo setcap cap_sys_nice+ep monado-service
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [select_physical_device] Choosing Vulkan device index
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [select_physical_device] Available GPUs
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [vk_print_device_info] GPU index 0
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         name: NVIDIA GeForce RTX 2060
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         vendor: 0x10de
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         product: 0x1f08
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         apiVersion: 1.3.289
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         driverVersion: 0x8d4e4040
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [vk_print_device_info] GPU index 1
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         name: llvmpipe (LLVM 18.1.8, 256 bits)
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         vendor: 0x10005
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         product: 0x0000
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_CPU
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         apiVersion: 1.3.289
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         driverVersion: 0x00000001
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [vk_print_device_info] Selected GPU: 0
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         name: NVIDIA GeForce RTX 2060
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         vendor: 0x10de
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         product: 0x1f08
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         apiVersion: 1.3.289
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         driverVersion: 0x8d4e4040
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using required device ext VK_KHR_swapchain
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using required device ext VK_KHR_dedicated_allocation
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_fence
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_memory
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_semaphore
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using required device ext VK_KHR_get_memory_requirements2
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_memory_fd
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] NOT using optional device ext VK_GOOGLE_display_timing
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_global_priority
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_external_semaphore_fd
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_external_fence_fd
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_format_feature_flags2
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_global_priority
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_image_format_list
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_maintenance1
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_maintenance2
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_timeline_semaphore
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_calibrated_timestamps
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_robustness2
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [should_skip_optional_device_ext] Skipping optional instance extension VK_EXT_display_control because VK_EXT_display_surface_counter instance ext is not enabled
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_synchronization2
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_external_memory_dma_buf
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_image_drm_format_modifier
Nov 30 10:11:18 ryzennova wivrn-server[2332243]: DEBUG [filter_device_features] Features:
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         null_descriptor: 1
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         shader_image_gather_extended: 1
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         shader_storage_image_write_without_format: 1
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         timeline_semaphore: 1
Nov 30 10:11:18 ryzennova wivrn-server[2332243]:         synchronization_2: 1
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:  INFO [create_device] Created device and COMPUTE queue with QUEUE_GLOBAL_PRIORITY_MEDIUM.
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:  INFO [vk_print_device_info] Device info:
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         name: NVIDIA GeForce RTX 2060
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         vendor: 0x10de
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         product: 0x1f08
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         apiVersion: 1.3.289
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         driverVersion: 0x8d4e4040
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:  INFO [vk_print_features_info] Features:
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         timestamp_compute_and_graphics: true
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         timestamp_period: 1.000000
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         timestamp_valid_bits: 64
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         timeline_semaphore: true
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:  INFO [vk_print_external_handles_info] Supported images:
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         VK_EXTERNAL_MEMORY_HANDLE_TYPE_OPAQUE_FD_BIT:
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:                 color import=true export=true
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:                 depth import=true export=true
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:  INFO [vk_print_external_handles_info] Supported fences:
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         VK_EXTERNAL_FENCE_HANDLE_TYPE_SYNC_FD_BIT: true
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         VK_EXTERNAL_FENCE_HANDLE_TYPE_OPAQUE_FD_BIT: true
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:  INFO [vk_print_external_handles_info] Supported semaphores:
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         VK_EXTERNAL_SEMAPHORE_HANDLE_TYPE_SYNC_FD_BIT(binary): true
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         VK_EXTERNAL_SEMAPHORE_HANDLE_TYPE_OPAQUE_FD_BIT(binary): true
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         VK_EXTERNAL_SEMAPHORE_HANDLE_TYPE_SYNC_FD_BIT(timeline): false
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         VK_EXTERNAL_SEMAPHORE_HANDLE_TYPE_OPAQUE_FD_BIT(timeline): true
Nov 30 10:11:19 ryzennova wivrn-server[2332243]: DEBUG [fill_in_results] Selected 0 with uuid: 83 12 95 7f 6b e4 d6 19 78 91 37 4f 78 dc c2 75
Nov 30 10:11:19 ryzennova wivrn-server[2332243]: DEBUG [fill_in_results] Suggest 0 with uuid: 83 12 95 7f 6b e4 d6 19 78 91 37 4f 78 dc c2 75 to clients
Nov 30 10:11:19 ryzennova wivrn-server[2332243]: DEBUG [render_shaders_load] Shaders loaded!
Nov 30 10:11:19 ryzennova wivrn-server[2332243]: DEBUG [renderer_ensure_images_and_renderings] Creating images and renderings (force_recreate: false).
Nov 30 10:11:19 ryzennova wivrn-server[2332243]: DEBUG [create_images] Creating 3 images.
Nov 30 10:11:19 ryzennova wivrn-server[2332243]: DEBUG [renderer_create_renderings_and_fences] Allocating 3 Command Buffers.
Nov 30 10:11:19 ryzennova wivrn-server[2332243]: DEBUG [comp_main_create_system_compositor] Done 0x56365736a860
Nov 30 10:11:19 ryzennova wivrn-server[2332243]: DEBUG [is_format_supported] Format 'VK_FORMAT_R16G16B16_UNORM' cannot be sampled from in optimal layout!
Nov 30 10:11:19 ryzennova wivrn-server[2332243]: DEBUG [is_format_supported] Format 'VK_FORMAT_R16G16B16_SFLOAT' cannot be sampled from in optimal layout!
Nov 30 10:11:19 ryzennova wivrn-server[2332243]: DEBUG [is_format_supported] Format 'VK_FORMAT_R8G8B8_SRGB' cannot be sampled from in optimal layout!
Nov 30 10:11:19 ryzennova wivrn-server[2332243]: DEBUG [is_format_supported] Format 'VK_FORMAT_R8G8B8_UNORM' cannot be sampled from in optimal layout!
Nov 30 10:11:19 ryzennova wivrn-server[2332243]: DEBUG [is_format_supported] Format 'VK_FORMAT_B8G8R8_UNORM' cannot be sampled from in optimal layout!
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:  INFO [comp_vulkan_formats_log] Supported formats:
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         VK_FORMAT_R16G16B16A16_UNORM: true
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         VK_FORMAT_R16G16B16A16_SFLOAT: true
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         VK_FORMAT_R16G16B16_UNORM: false
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         VK_FORMAT_R16G16B16_SFLOAT: false
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         VK_FORMAT_R8G8B8A8_SRGB: true
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         VK_FORMAT_B8G8R8A8_SRGB: true
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         VK_FORMAT_R8G8B8_SRGB: false
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         VK_FORMAT_R8G8B8A8_UNORM: true
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         VK_FORMAT_B8G8R8A8_UNORM: true
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         VK_FORMAT_R8G8B8_UNORM: false
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         VK_FORMAT_B8G8R8_UNORM: false
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         VK_FORMAT_R5G6B5_UNORM_PACK16: true
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         VK_FORMAT_R32_SFLOAT: true
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         VK_FORMAT_D32_SFLOAT: true
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         VK_FORMAT_D16_UNORM: true
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         VK_FORMAT_X8_D24_UNORM_PACK32: true
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         VK_FORMAT_D24_UNORM_S8_UINT: true
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         VK_FORMAT_D32_SFLOAT_S8_UINT: true
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:         VK_FORMAT_S8_UINT: true
Nov 30 10:11:19 ryzennova wivrn-server[2332243]: XRT_TRACK_VARIABLES=FALSE (nil)
Nov 30 10:11:19 ryzennova wivrn-server[2332243]: XRT_TRACKING_ORIGIN_OFFSET_X=0.000000 (nil)
Nov 30 10:11:19 ryzennova wivrn-server[2332243]: XRT_TRACKING_ORIGIN_OFFSET_Y=0.000000 (nil)
Nov 30 10:11:19 ryzennova wivrn-server[2332243]: XRT_TRACKING_ORIGIN_OFFSET_Z=0.000000 (nil)
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:  WARN [u_linux_try_to_set_realtime_priority_on_thread] Could not raise priority for thread 'Multi Client Module'
Nov 30 10:11:19 ryzennova wivrn-server[2332243]: DEBUG [compositor_begin_session] BEGIN_SESSION
Nov 30 10:11:19 ryzennova wivrn-server[2332243]: XRT_NO_STDIN=FALSE (nil)
Nov 30 10:11:19 ryzennova wivrn-server[2332243]:  INFO [print_linux_end_user_started_information]
Nov 30 10:11:19 ryzennova wivrn-server[2332243]: ################################################################################
Nov 30 10:11:19 ryzennova wivrn-server[2332243]: #                                                                              #
Nov 30 10:11:19 ryzennova wivrn-server[2332243]: #                        The Monado service has started.                       #
Nov 30 10:11:19 ryzennova wivrn-server[2332243]: #                                                                              #
Nov 30 10:11:19 ryzennova wivrn-server[2332243]: ################################################################################
Nov 30 10:11:19 ryzennova wivrn-server[2332243]: DEBUG [compositor_end_session] END_SESSION
Nov 30 10:11:20 ryzennova wivrn-server[2332243]:  INFO [client_loop] Client 1 connected
Nov 30 10:11:20 ryzennova wivrn-server[2332243]:  INFO [ipc_handle_instance_describe_client] Client info:
Nov 30 10:11:20 ryzennova wivrn-server[2332243]:         id: 1
Nov 30 10:11:20 ryzennova wivrn-server[2332243]:         application_name: 'OpenComposite_wine64-preloader'
Nov 30 10:11:20 ryzennova wivrn-server[2332243]:         pid: 2332249
Nov 30 10:11:20 ryzennova wivrn-server[2332243]:         extensions:
Nov 30 10:11:20 ryzennova wivrn-server[2332243]:                 ext_hand_tracking_enabled: true
Nov 30 10:11:20 ryzennova wivrn-server[2332243]:                 ext_eye_gaze_interaction_enabled: false
Nov 30 10:11:20 ryzennova wivrn-server[2332243]:                 ext_hand_interaction_enabled: false
Nov 30 10:11:20 ryzennova wivrn-server[2332243]: U_PACING_APP_MIN_MARGIN_MS=2.000000 (nil)
Nov 30 10:11:20 ryzennova wivrn-server[2332243]: U_PACING_APP_MIN_TIME_MS=1.000000 (nil)
Nov 30 10:11:20 ryzennova wivrn-server[2332243]: DEBUG [compositor_begin_session] BEGIN_SESSION
Nov 30 10:11:20 ryzennova wivrn-server[2332243]: DEBUG [compositor_end_session] END_SESSION
Nov 30 10:11:20 ryzennova wivrn-server[2332243]:  INFO [client_loop] Client 2 connected
Nov 30 10:11:20 ryzennova wivrn-server[2332243]:  INFO [ipc_handle_instance_describe_client] Client info:
Nov 30 10:11:20 ryzennova wivrn-server[2332243]:         id: 2
Nov 30 10:11:20 ryzennova wivrn-server[2332243]:         application_name: 'wineopenxr test instance'
Nov 30 10:11:20 ryzennova wivrn-server[2332243]:         pid: 2332249
Nov 30 10:11:20 ryzennova wivrn-server[2332243]:         extensions:
Nov 30 10:11:20 ryzennova wivrn-server[2332243]:                 ext_hand_tracking_enabled: false
Nov 30 10:11:20 ryzennova wivrn-server[2332243]:                 ext_eye_gaze_interaction_enabled: false
Nov 30 10:11:20 ryzennova wivrn-server[2332243]:                 ext_hand_interaction_enabled: false
Nov 30 10:11:20 ryzennova wivrn-server[2332243]:  INFO [client_loop] Client disconnected.
Nov 30 10:11:21 ryzennova wivrn-server[2332243]:  INFO [client_loop] Client 3 connected
Nov 30 10:11:21 ryzennova wivrn-server[2332243]:  INFO [ipc_handle_instance_describe_client] Client info:
Nov 30 10:11:21 ryzennova wivrn-server[2332243]:         id: 3
Nov 30 10:11:21 ryzennova wivrn-server[2332243]:         application_name: 'Unity Application'
Nov 30 10:11:21 ryzennova wivrn-server[2332243]:         pid: 2332479
Nov 30 10:11:21 ryzennova wivrn-server[2332243]:         extensions:
Nov 30 10:11:21 ryzennova wivrn-server[2332243]:                 ext_hand_tracking_enabled: false
Nov 30 10:11:21 ryzennova wivrn-server[2332243]:                 ext_eye_gaze_interaction_enabled: false
Nov 30 10:11:21 ryzennova wivrn-server[2332243]:                 ext_hand_interaction_enabled: false
Nov 30 10:11:23 ryzennova wivrn-server[2332243]:  INFO [client_loop] Client disconnected.
Nov 30 10:11:23 ryzennova wivrn-server[2332243]:  INFO [client_loop] Client 4 connected
Nov 30 10:11:23 ryzennova wivrn-server[2332243]:  INFO [ipc_handle_instance_describe_client] Client info:
Nov 30 10:11:23 ryzennova wivrn-server[2332243]:         id: 4
Nov 30 10:11:23 ryzennova wivrn-server[2332243]:         application_name: 'Beat Saber'
Nov 30 10:11:23 ryzennova wivrn-server[2332243]:         pid: 2332479
Nov 30 10:11:23 ryzennova wivrn-server[2332243]:         extensions:
Nov 30 10:11:23 ryzennova wivrn-server[2332243]:                 ext_hand_tracking_enabled: false
Nov 30 10:11:23 ryzennova wivrn-server[2332243]:                 ext_eye_gaze_interaction_enabled: false
Nov 30 10:11:23 ryzennova wivrn-server[2332243]:                 ext_hand_interaction_enabled: false
Nov 30 10:11:24 ryzennova wivrn-server[2332243]: DEBUG [compositor_begin_session] BEGIN_SESSION
Nov 30 10:11:30 ryzennova wivrn-server[2332243]: DEBUG [comp_swapchain_create_init] CREATE 0x7fe2c0009be0 2564x2824 VK_FORMAT_R8G8B8A8_SRGB (43)
Nov 30 10:11:30 ryzennova wivrn-server[2332243]: DEBUG [comp_swapchain_create_init] CREATE 0x7fe2c0023d70 2564x2824 VK_FORMAT_R8G8B8A8_SRGB (43)
Nov 30 10:11:30 ryzennova wivrn-server[2332243]: U_PACING_APP_LOG=warn (nil)
Nov 30 10:11:30 ryzennova wivrn-server[2332243]: U_PACING_APP_USE_MIN_FRAME_PERIOD=FALSE (nil)
Nov 30 10:11:33 ryzennova wivrn-server[2332243]: DEBUG [comp_swapchain_create_init] CREATE 0x7fe2c0028530 2052x2260 VK_FORMAT_R8G8B8A8_SRGB (43)
Nov 30 10:11:33 ryzennova wivrn-server[2332243]: DEBUG [comp_swapchain_create_init] CREATE 0x7fe2c002c9d0 2052x2260 VK_FORMAT_R8G8B8A8_SRGB (43)
Nov 30 10:15:50 ryzennova wivrn-server[2332243]:  WARN [transfer_layers_locked] Session is visible but not active.
Nov 30 10:15:50 ryzennova wivrn-server[2332243]:  INFO [client_loop] Client disconnected.
Nov 30 10:15:50 ryzennova wivrn-server[2332243]: DEBUG [compositor_end_session] END_SESSION
Nov 30 10:15:51 ryzennova wivrn-server[2332243]:  INFO [client_loop] Client disconnected.

```
