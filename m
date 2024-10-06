From: "lumpsoid" <lumpsoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: starting obsidian causing nvidia gpu process crash on wayland
Date: Sun, 06 Oct 2024 14:14:03 +0000
Message-ID: <346881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346881
X-GitHub-Login: lumpsoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
starting obsidian package from nixos unstable crashes

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p obsidian`
2. `obsidian`

### Expected behavior
run `obsidian` will open obisdian app window

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.
on `obsidian` run from the console
```
obsidian
2024-10-06 14:00:44 Loading main app package /nix/store/wysnzfz8c9wrpi909fnswb0mh4hl2djr-obsidian-1.6.7/share/obsidian/obsidian.asar
Ignored: Error: ENOENT: no such file or directory, unlink '/home/qq/.config/obsidian/d9d3126d930bdfa1.json'
Updates disabled.
[14742:1006/160046.586112:ERROR:angle_platform_impl.cc(44)] ImageEGL.cpp:112 (operator()): eglCreateImage failed with 0x00003003
ERR: ImageEGL.cpp:112 (operator()): eglCreateImage failed with 0x00003003
[14742:1006/160046.586260:ERROR:scoped_egl_image.cc(23)] Failed to create EGLImage: EGL_SUCCESS
[14742:1006/160046.586354:ERROR:native_pixmap_egl_binding.cc(113)] Unable to initialize binding from pixmap
[14742:1006/160046.586461:ERROR:ozone_image_backing.cc(331)] OzoneImageBacking::ProduceSkiaGanesh failed to create GL representation
[14742:1006/160046.586534:ERROR:shared_image_manager.cc(231)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: OzoneImageBacking
[14742:1006/160046.586635:ERROR:gpu_service_impl.cc(1164)] Exiting GPU process because some drivers can't recover from errors. GPU process will restart shortly.
[14676:1006/160046.596928:ERROR:gpu_process_host.cc(1007)] GPU process exited unexpectedly: exit_code=8704
[14799:1006/160046.807399:ERROR:angle_platform_impl.cc(44)] ImageEGL.cpp:112 (operator()): eglCreateImage failed with 0x00003003
ERR: ImageEGL.cpp:112 (operator()): eglCreateImage failed with 0x00003003
[14799:1006/160046.807511:ERROR:scoped_egl_image.cc(23)] Failed to create EGLImage: EGL_SUCCESS
[14799:1006/160046.807602:ERROR:native_pixmap_egl_binding.cc(113)] Unable to initialize binding from pixmap
[14799:1006/160046.807730:ERROR:ozone_image_backing.cc(331)] OzoneImageBacking::ProduceSkiaGanesh failed to create GL representation
[14799:1006/160046.807824:ERROR:shared_image_manager.cc(231)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: OzoneImageBacking
[14799:1006/160046.807953:ERROR:gpu_service_impl.cc(1164)] Exiting GPU process because some drivers can't recover from errors. GPU process will restart shortly.
[14676:1006/160046.818387:ERROR:gpu_process_host.cc(1007)] GPU process exited unexpectedly: exit_code=8704
[14829:1006/160047.027499:ERROR:angle_platform_impl.cc(44)] ImageEGL.cpp:112 (operator()): eglCreateImage failed with 0x00003003
ERR: ImageEGL.cpp:112 (operator()): eglCreateImage failed with 0x00003003
[14829:1006/160047.027608:ERROR:scoped_egl_image.cc(23)] Failed to create EGLImage: EGL_SUCCESS
[14829:1006/160047.027674:ERROR:native_pixmap_egl_binding.cc(113)] Unable to initialize binding from pixmap
[14829:1006/160047.027724:ERROR:ozone_image_backing.cc(331)] OzoneImageBacking::ProduceSkiaGanesh failed to create GL representation
[14829:1006/160047.027798:ERROR:shared_image_manager.cc(231)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: OzoneImageBacking
[14829:1006/160047.027874:ERROR:gpu_service_impl.cc(1164)] Exiting GPU process because some drivers can't recover from errors. GPU process will restart shortly.
[14676:1006/160047.037823:ERROR:gpu_process_host.cc(1007)] GPU process exited unexpectedly: exit_code=8704
```
at the same time in `journalctl` we can see
```
Oct 06 16:00:46 nixos kernel: [drm:__nv_drm_gem_nvkms_memory_prime_get_sg_table [nvidia_drm]] *ERROR* [nvidia-drm] [GPU ID 0x00000100] Cannot create sg_table for NvKmsKapiMemory 0x00000000057f380d
Oct 06 16:00:46 nixos kernel: [drm:__nv_drm_gem_nvkms_memory_prime_get_sg_table [nvidia_drm]] *ERROR* [nvidia-drm] [GPU ID 0x00000100] Cannot create sg_table for NvKmsKapiMemory 0x00000000bc0bedd8
Oct 06 16:00:47 nixos kernel: [drm:__nv_drm_gem_nvkms_memory_prime_get_sg_table [nvidia_drm]] *ERROR* [nvidia-drm] [GPU ID 0x00000100] Cannot create sg_table for NvKmsKapiMemory 0x00000000ee23b737
```
nvidia driver version
```
nvidia-smi
Sun Oct  6 16:06:18 2024       
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 560.35.03              Driver Version: 560.35.03      CUDA Version: 12.6     |
|-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  NVIDIA GeForce RTX 3070 ...    Off |   00000000:01:00.0 Off |                  N/A |
| N/A   37C    P5             18W /   40W |       9MiB /   8192MiB |      5%      Default |
|                                         |                        |                  N/A |
+-----------------------------------------+------------------------+----------------------+
                                                                                         
+-----------------------------------------------------------------------------------------+
| Processes:                                                                              |
|  GPU   GI   CI        PID   Type   Process name                              GPU Memory |
|        ID   ID                                                               Usage      |
|=========================================================================================|
|    0   N/A  N/A      2451      G   /etc/profiles/per-user/qq/bin/hyprland          2MiB |
+-----------------------------------------------------------------------------------------+
```
nixos configuration has
```nix
    environment.sessionVariables = {
      #Hint electron apps to use wayland
      NIXOS_OZONE_WL = "1";
    };
```
also I configured nvidia for offload usage, but I don't start obsidian with it, so I don't understand why electron messing up nvidia-drm.

I can successfully open obsidian with `obsidian --disable-gpu`. But cleaning gpu cache `rm -rf ~/.config/obsidian/GPUCache/` doesn't change anything. ([issue](https://github.com/NixOS/nixpkgs/issues/270699#issuecomment-1838088569) where it was suggested)

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.52, NixOS, 24.11 (Vicuna), 24.11.20240926.1925c60`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.7`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05"`
 - nixpkgs: `/nix/store/fpivx4sjcp2vk4rp9nhliln5cwcp3kc6-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346881
