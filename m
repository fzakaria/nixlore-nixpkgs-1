From: "Shlok-Bhakta" <Shlok-Bhakta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Blender Using llvmpipe instead of Nvidia on Update 24.05 -> 24.11
Date: Wed, 04 Dec 2024 18:40:17 +0000
Message-ID: <361836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361836
X-GitHub-Login: Shlok-Bhakta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

2/12/2024s
- Issue upon upgrade from 24.05 -> 24.11
- Blender Not Working
- LLVM Pipe Instead of NVIDIA
- Works on laptop
- Worked in 24.05

## 24.05
```bash
glxinfo | grep "OpenGL version"
```
> OpenGL version string: 4.6.0 NVIDIA 550.78
```bash
glxinfo | grep "OpenGL renderer"
```
> OpenGL renderer string: NVIDIA GeForce RTX 2060/PCIe/SSE2
```bash
nvidia-smi                                                            
```
```
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 550.78                 Driver Version: 550.78         CUDA Version: 12.4     |
|-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  NVIDIA GeForce RTX 2060        Off |   00000000:0A:00.0  On |                  N/A |
| 31%   39C    P0             31W /  170W |     851MiB /   6144MiB |      7%      Default |
|                                         |                        |                  N/A |
+-----------------------------------------+------------------------+----------------------+

+-----------------------------------------------------------------------------------------+
| Processes:                                                                              |
|  GPU   GI   CI        PID   Type   Process name                              GPU Memory |
|        ID   ID                                                               Usage      |
|=========================================================================================|
|    0   N/A  N/A      2411      G   ...c90hy96r4-xorg-server-21.1.13/bin/X         22MiB |
|    0   N/A  N/A      2606      G   ...rofiles/per-user/shlok/bin/Hyprland        343MiB |
|    0   N/A  N/A      2700      G   ...xtcloud-client-3.13.0/bin/nextcloud         17MiB |
|    0   N/A  N/A      2844      G   Xwayland                                        3MiB |
|    0   N/A  N/A      2897      G   ...yOnDemand --variations-seed-version         50MiB |
|    0   N/A  N/A      3015      G   ...erProcess --variations-seed-version         16MiB |
|    0   N/A  N/A      3428      G   zen                                           253MiB |
|    0   N/A  N/A      3892      G   /etc/profiles/per-user/shlok/bin/kitty         28MiB |
+-----------------------------------------------------------------------------------------+
```
```bash
goo-engine-fhs --debug-gpu-force-workarounds
```
```
Read prefs: "/home/shlok/.config/blender/4.1/config/userpref.blend"
libEGL warning: egl: failed to create dri2 screen
DRM kernel driver 'nvidia-drm' in use. NVK requires nouveau.

GL: Forcing workaround usage and disabling extensions.
    OpenGL identification strings
    vendor: Mesa
    renderer: zink Vulkan 1.3(NVIDIA GeForce RTX 2060 (NVIDIA_PROPRIETARY))
    version: 4.6 (Core Profile) Mesa 24.0.7
```
## 24.11
```
glxinfo | grep "OpenGL version"
```
> OpenGL version string: 4.6.0 NVIDIA 550.135
```bash
glxinfo | grep "OpenGL renderer"
```
> OpenGL renderer string: NVIDIA GeForce RTX 2060/PCIe/SSE2
```bash
nvidia-smi                                                            
```
```
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 550.135                Driver Version: 550.135        CUDA Version: 12.4     |
|-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  NVIDIA GeForce RTX 2060        Off |   00000000:0A:00.0  On |                  N/A |
| 40%   39C    P0             31W /  170W |     922MiB /   6144MiB |      3%      Default |
|                                         |                        |                  N/A |
+-----------------------------------------+------------------------+----------------------+

+-----------------------------------------------------------------------------------------+
| Processes:                                                                              |
|  GPU   GI   CI        PID   Type   Process name                              GPU Memory |
|        ID   ID                                                               Usage      |
|=========================================================================================|
|    0   N/A  N/A      1678      G   ...qhb7mi0d9-xorg-server-21.1.14/bin/X         22MiB |
|    0   N/A  N/A      2276      G   ...rofiles/per-user/shlok/bin/Hyprland        354MiB |
|    0   N/A  N/A      2778      G   ...xtcloud-client-3.14.3/bin/nextcloud          2MiB |
|    0   N/A  N/A      2851      G   Xwayland                                        3MiB |
|    0   N/A  N/A      3026      G   ...yOnDemand --variations-seed-version         45MiB |
|    0   N/A  N/A      3027      G   ...erProcess --variations-seed-version         16MiB |
|    0   N/A  N/A      3430      G   zen                                           166MiB |
|    0   N/A  N/A      8601      G   ...erProcess --variations-seed-version        139MiB |
|    0   N/A  N/A      8856      G   kitty                                          28MiB |
+-----------------------------------------------------------------------------------------+

```
```bash
goo-engine-fhs --debug-gpu-force-workarounds
```
```
Read prefs: "/home/shlok/.config/blender/4.1/config/userpref.blend"
libEGL warning: egl: failed to create dri2 screen
EGL Error (0x3009): EGL_BAD_MATCH: Arguments are inconsistent (for example, a valid context requires buffers not supplied by a valid surface).

GL: Forcing workaround usage and disabling extensions.
    OpenGL identification strings
    vendor: Mesa
    renderer: llvmpipe (LLVM 18.1.8, 256 bits)
    version: 4.5 (Core Profile) Mesa 24.2.6

EGL Error (0x3009): EGL_BAD_MATCH: Arguments are inconsistent (for example, a valid context requires buffers not supplied by a valid surface).

```
## Blender
I am using a fork of Blender 4.1.1 (compiled in a ubuntu docker container and turned into an app image) called [goo-engine](github.com/dillongoostudios/goo-engine) it was working perfectly fine in NixOS 24.05, and it also works fine on my laptop because I think It's using the intel integrated graphics whereas my desktop doesn't have that

It seems to have switched from
```diff
- renderer: zink Vulkan 1.3(NVIDIA GeForce RTX 2060 (NVIDIA_PROPRIETARY))
+ renderer: llvmpipe (LLVM 18.1.8, 256 bits)
```
This is probably bad as I assume that is also supposed to be using my nvidia card and not the llvmpipe software renderer

Neuvou does make it launch but then I have issues with hyprland becoming really laggy and slow (maybe not configured correctly??)
```diff
- services.xserver.videoDrivers = ["nvidia"];
+ services.xserver.videoDrivers = ["neuvou"];

- hardware.nvidia = {
- 	modesetting.enable = true;
- 	open = false;
- 	nvidiaSettings = true;
- 	package = config.boot.kernelPackages.nvidiaPackages.stable;
- };
```
The things I changed from the 24.05 -> 24.11 that matter are:
[Update Commit](https://github.com/Shlok-Bhakta/nixos-config/commit/30d507e8f45bb3b5496487c925942d33f4f79601)
### flake.nix
Just the main flake my system uses to rebuild (switched from ref to branch)
```diff
- inputs.nixpkgs.url = "github:nixos/nixpkgs?ref=24.05";
+ inputs.nixpkgs.url = "github:nixos/nixpkgs/release-24.11";
```
### System-Settings.nix
Notable changes are that the 6.9 kernel is no longer supported so just bumped to latest
```diff
- boot.kernelPackages = pkgs.linuxKernel.packages.linux_6_9;
+ boot.kernelPackages = pkgs.linuxPackages_latest;

- hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.stable;
+ hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.production;
```
I had to switch from stable to production because
```
error: Package ‘nvidia-x11-560.35.03-6.12.1’ in /nix/store/ljk3wvwqqzbmz0pys49ii18qmsi5aibc-source/pkgs/os-specific/linux/nvidia-x11/generic.nix:278 is marked as broken, refusing to evaluate.
```
I think it may be some issue with the latest kernel + NVIDIA?? Not sure though as I have not been able to figure it out for a while and I can't find anything on the internet as the update is so new

Super weird stuff though as the card is still picked up through `nvidia smi` and `glxinfo`, but I can't seem to get it to be picked up in blender. Any help would be appreciated

## Steps To Reproduce

Steps to reproduce the behavior:

- Build goo engine (cant distribute a build unfortunately)
- Run Hyprland

## Expected behavior

Goo Engine should open up to a regular blender interface

## Screenshots

![goo engine blank screen](https://github.com/user-attachments/assets/811e9043-764a-4758-8cd5-18cce6dbf5d2)

## Additional context

I think its an issue with nvidia? I want to try to use the drivers I used to have but I can't seem to build them either. I would be willing to switch to neuvou if I can get hyprland to cooperate and not be laggy so if thats the solution then im down.

Also It may be a bigger issue that the stable nvidia driver is broken lol how did that happen.

## Metadata

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.1, NixOS, 24.11 (Vicuna), 24.11.20241130.62c435d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `""`
 - nixpkgs: `/nix/store/ljk3wvwqqzbmz0pys49ii18qmsi5aibc-source`

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361836
