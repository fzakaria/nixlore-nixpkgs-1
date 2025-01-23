From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wivrn: fix cuda non-free exception
Date: Thu, 23 Jan 2025 04:05:42 +0000
Message-ID: <375327.c2608808959@nixpkgs.nixlore.dev>
In-Reply-To: <375327@nixpkgs.nixlore.dev>
References: <375327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375327#issuecomment-2608808959
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PassiveLemon Hey sorry for the delay. Gave it a test just a few minutes ago and the NVENC issues pop back up again with it saying `nvidia GPU detected, but nvenc support not compiled`
```
Jan 22 22:03:56 ryzennova wivrn-server[1690714]: Client connected
Jan 22 22:03:56 ryzennova wivrn-server[1690714]: Server started, PID 1697539
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: XRT_JSON_LOG=FALSE (nil)
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: IPC_LOG=info (nil)
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:  INFO [ipc_server_main]  '0.22' starting up...
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: XRT_LOG=warn (nil)
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: IPC_EXIT_ON_DISCONNECT=FALSE (off)
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [comp_main_create_system_compositor] Doing init 0x55ce0d115a30
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: XRT_COMPOSITOR_DEFAULT_FRAMERATE=60 (nil)
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: XRT_COMPOSITOR_COMPUTE=TRUE (1)
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: XRT_DISTORTION_MIP_LEVELS=0 (0)
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: XRT_COMPOSITOR_XCB_DISPLAY=-1 (nil)
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: XRT_COMPOSITOR_XCB_FULLSCREEN=FALSE (nil)
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: XRT_COMPOSITOR_LOG=debug (debug)
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: XRT_COMPOSITOR_PRINT_MODES=FALSE (nil)
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: XRT_COMPOSITOR_FORCE_GPU_INDEX=-1 (nil)
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: XRT_COMPOSITOR_FORCE_CLIENT_GPU_INDEX=-1 (nil)
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: XRT_COMPOSITOR_DESIRED_MODE=-1 (nil)
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: XRT_COMPOSITOR_SCALE_PERCENTAGE=100 (100)
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: XRT_COMPOSITOR_FORCE_NVIDIA_DISPLAY=(null) (nil)
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: XRT_COMPOSITOR_FORCE_NVIDIA=FALSE (nil)
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: XRT_COMPOSITOR_FORCE_VK_DISPLAY=-1 (nil)
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: XRT_COMPOSITOR_FORCE_RANDR=FALSE (nil)
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: XRT_COMPOSITOR_FORCE_WAYLAND_DIRECT=FALSE (nil)
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: XRT_COMPOSITOR_FORCE_XCB=FALSE (nil)
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: XRT_COMPOSITOR_FORCE_WAYLAND=FALSE (nil)
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:  WARN [compositor_check_and_prepare_xdev] Had to fill in meshuv on xdev 'WiVRn HMD', this should be done in the driver.
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: XRT_COMPOSITOR_DISABLE_DEFERRED=FALSE (nil)
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [compositor_try_window] Target backend (null) initialized!
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [vk_build_instance_extensions] Using optional instance ext VK_EXT_swapchain_colorspace
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [should_skip_optional_instance_ext] Skipping optional instance extension VK_EXT_display_surface_counter because VK_KHR_display is not enabled
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [select_physical_device] Choosing Vulkan device index
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [select_physical_device] Available GPUs
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [vk_print_device_info] GPU index 0
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         name: NVIDIA GeForce RTX 2060
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         vendor: 0x10de
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         product: 0x1f08
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         apiVersion: 1.3.289
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         driverVersion: 0x8d534000
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [vk_print_device_info] GPU index 1
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         name: llvmpipe (LLVM 19.1.6, 256 bits)
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         vendor: 0x10005
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         product: 0x0000
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_CPU
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         apiVersion: 1.3.296
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         driverVersion: 0x00000001
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [vk_print_device_info] Selected GPU: 0
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         name: NVIDIA GeForce RTX 2060
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         vendor: 0x10de
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         product: 0x1f08
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         apiVersion: 1.3.289
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         driverVersion: 0x8d534000
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using required device ext VK_KHR_swapchain
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using required device ext VK_KHR_dedicated_allocation
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_fence
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_memory
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_semaphore
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using required device ext VK_KHR_get_memory_requirements2
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_memory_fd
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] NOT using optional device ext VK_GOOGLE_display_timing
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_global_priority
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_external_semaphore_fd
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_external_fence_fd
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_format_feature_flags2
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_global_priority
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_image_format_list
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_maintenance1
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_maintenance2
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_timeline_semaphore
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_calibrated_timestamps
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_robustness2
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [should_skip_optional_device_ext] Skipping optional instance extension VK_EXT_display_control because VK_EXT_display_surface_counter instance ext is not enabled
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_synchronization2
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_external_memory_dma_buf
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_image_drm_format_modifier
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_video_queue
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_video_encode_queue
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_video_encode_h264
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_video_encode_h265
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [filter_device_features] Features:
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         null_descriptor: 1
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         shader_image_gather_extended: 1
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         shader_storage_image_write_without_format: 1
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         timeline_semaphore: 1
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         synchronization_2: 1
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [vk_create_device] Creating video encode queue, family index 4
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [vk_create_device] vkCreateDevice: VK_ERROR_NOT_PERMITTED_KHR (-1000174001)
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [vk_create_device] Is CAP_SYS_NICE set? Try: sudo setcap cap_sys_nice+ep monado-service
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [select_physical_device] Choosing Vulkan device index
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [select_physical_device] Available GPUs
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [vk_print_device_info] GPU index 0
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         name: NVIDIA GeForce RTX 2060
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         vendor: 0x10de
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         product: 0x1f08
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         apiVersion: 1.3.289
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         driverVersion: 0x8d534000
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [vk_print_device_info] GPU index 1
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         name: llvmpipe (LLVM 19.1.6, 256 bits)
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         vendor: 0x10005
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         product: 0x0000
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_CPU
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         apiVersion: 1.3.296
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         driverVersion: 0x00000001
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [vk_print_device_info] Selected GPU: 0
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         name: NVIDIA GeForce RTX 2060
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         vendor: 0x10de
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         product: 0x1f08
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         apiVersion: 1.3.289
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         driverVersion: 0x8d534000
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using required device ext VK_KHR_swapchain
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using required device ext VK_KHR_dedicated_allocation
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_fence
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_memory
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_semaphore
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using required device ext VK_KHR_get_memory_requirements2
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_memory_fd
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] NOT using optional device ext VK_GOOGLE_display_timing
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_global_priority
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_external_semaphore_fd
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_external_fence_fd
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_format_feature_flags2
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_global_priority
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_image_format_list
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_maintenance1
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_maintenance2
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_timeline_semaphore
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_calibrated_timestamps
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_robustness2
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [should_skip_optional_device_ext] Skipping optional instance extension VK_EXT_display_control because VK_EXT_display_surface_counter instance ext is not enabled
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_synchronization2
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_external_memory_dma_buf
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_image_drm_format_modifier
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_video_queue
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_video_encode_queue
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_video_encode_h264
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_video_encode_h265
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [filter_device_features] Features:
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         null_descriptor: 1
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         shader_image_gather_extended: 1
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         shader_storage_image_write_without_format: 1
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         timeline_semaphore: 1
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         synchronization_2: 1
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [vk_create_device] Creating video encode queue, family index 4
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [vk_create_device] vkCreateDevice: VK_ERROR_NOT_PERMITTED_KHR (-1000174001)
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [vk_create_device] Is CAP_SYS_NICE set? Try: sudo setcap cap_sys_nice+ep monado-service
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [select_physical_device] Choosing Vulkan device index
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [select_physical_device] Available GPUs
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [vk_print_device_info] GPU index 0
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         name: NVIDIA GeForce RTX 2060
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         vendor: 0x10de
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         product: 0x1f08
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         apiVersion: 1.3.289
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         driverVersion: 0x8d534000
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [vk_print_device_info] GPU index 1
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         name: llvmpipe (LLVM 19.1.6, 256 bits)
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         vendor: 0x10005
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         product: 0x0000
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_CPU
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         apiVersion: 1.3.296
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         driverVersion: 0x00000001
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [vk_print_device_info] Selected GPU: 0
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         name: NVIDIA GeForce RTX 2060
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         vendor: 0x10de
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         product: 0x1f08
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         apiVersion: 1.3.289
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         driverVersion: 0x8d534000
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using required device ext VK_KHR_swapchain
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using required device ext VK_KHR_dedicated_allocation
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_fence
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_memory
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_semaphore
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using required device ext VK_KHR_get_memory_requirements2
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using required device ext VK_KHR_external_memory_fd
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] NOT using optional device ext VK_GOOGLE_display_timing
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_global_priority
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_external_semaphore_fd
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_external_fence_fd
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_format_feature_flags2
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_global_priority
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_image_format_list
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_maintenance1
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_maintenance2
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_timeline_semaphore
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_calibrated_timestamps
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_robustness2
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [should_skip_optional_device_ext] Skipping optional instance extension VK_EXT_display_control because VK_EXT_display_surface_counter instance ext is not enabled
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_synchronization2
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_external_memory_dma_buf
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_EXT_image_drm_format_modifier
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_video_queue
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_video_encode_queue
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_video_encode_h264
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [build_device_extensions] Using optional device ext VK_KHR_video_encode_h265
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [filter_device_features] Features:
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         null_descriptor: 1
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         shader_image_gather_extended: 1
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         shader_storage_image_write_without_format: 1
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         timeline_semaphore: 1
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         synchronization_2: 1
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [vk_create_device] Creating video encode queue, family index 4
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:  INFO [create_device] Created device and COMPUTE queue with QUEUE_GLOBAL_PRIORITY_MEDIUM.
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:  INFO [vk_print_device_info] Device info:
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         name: NVIDIA GeForce RTX 2060
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         vendor: 0x10de
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         product: 0x1f08
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         deviceType: VK_PHYSICAL_DEVICE_TYPE_DISCRETE_GPU
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         apiVersion: 1.3.289
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         driverVersion: 0x8d534000
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:  INFO [vk_print_features_info] Features:
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         timestamp_compute_and_graphics: true
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         timestamp_period: 1.000000
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         timestamp_valid_bits: 64
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         timeline_semaphore: true
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:  INFO [vk_print_external_handles_info] Supported images:
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         VK_EXTERNAL_MEMORY_HANDLE_TYPE_OPAQUE_FD_BIT:
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:                 color import=true export=true
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:                 depth import=true export=true
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:  INFO [vk_print_external_handles_info] Supported fences:
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         VK_EXTERNAL_FENCE_HANDLE_TYPE_SYNC_FD_BIT: true
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         VK_EXTERNAL_FENCE_HANDLE_TYPE_OPAQUE_FD_BIT: true
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:  INFO [vk_print_external_handles_info] Supported semaphores:
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         VK_EXTERNAL_SEMAPHORE_HANDLE_TYPE_SYNC_FD_BIT(binary): true
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         VK_EXTERNAL_SEMAPHORE_HANDLE_TYPE_OPAQUE_FD_BIT(binary): true
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         VK_EXTERNAL_SEMAPHORE_HANDLE_TYPE_SYNC_FD_BIT(timeline): false
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:         VK_EXTERNAL_SEMAPHORE_HANDLE_TYPE_OPAQUE_FD_BIT(timeline): true
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [fill_in_results] Selected 0 with uuid: 83 12 95 7f 6b e4 d6 19 78 91 37 4f 78 dc c2 75
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [fill_in_results] Suggest 0 with uuid: 83 12 95 7f 6b e4 d6 19 78 91 37 4f 78 dc c2 75 to clients
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [render_shaders_load] Shaders loaded!
Jan 22 22:03:56 ryzennova wivrn-server[1697539]:  WARN [fill_defaults] nvidia GPU detected, but nvenc support not compiled
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [renderer_ensure_images_and_renderings] Creating images and renderings (force_recreate: false).
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: DEBUG [create_images] Creating 3 images.
Jan 22 22:03:56 ryzennova wivrn-server[1697539]: nvenc support not enabled
Jan 22 22:03:56 ryzennova wivrn-server[1690714]: Server exited, exit status 1
Jan 22 22:03:57 ryzennova wivrn-server[1690714]: Service published: ryzennova
Jan 22 22:03:57 ryzennova .wivrn-server-w[1690714]: ../glib/gmain.c:5892: waitid(pid:1696569, pidfd=12) failed: No child processes (10). See documentation of g_child_watch_source_new() for possible causes.
Jan 22 22:03:57 ryzennova .wivrn-server-w[1690714]: Source ID 52 was not found when attempting to remove it
Jan 22 22:03:57 ryzennova wivrn-server[1690714]: Application exited, exit status 255

```
