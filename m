From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kernel 6.x: Hardware Acceleration fails on Wayland on Electron apps and Chromium browsers
Date: Sun, 16 Feb 2025 16:33:27 +0000
Message-ID: <382612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382612
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When using any kernel verson 6.12 and higher, many Electron apps are failing to start. I have tested this with Obsidian, Discord, Equibop, Vesktop and Legcord.
I have confirmed that anything below 6.12 works as expected.

This occurs on my desktop using an AMD RX 7800XT, but not on my laptop which uses an AMD Radeon 760M.

### Steps to reproduce

1. Use any kernel after 6.12, I believe this is done by default on unstable.
2. Launch an effected Electron app that uses GPU acceleration
3. If it fails to launch, try again with --disable-gpu and see that it 

### Expected behaviour

The app launching with GPU acceleration.

### Screenshots

_No response_

### Relevant log output

```console
[5899:0216/112650.076963:ERROR:angle_platform_impl.cc(44)] ImageEGL.cpp:112 (operator()): eglCreateImage failed with 0x00003009
ERR: ImageEGL.cpp:112 (operator()): eglCreateImage failed with 0x00003009
[5899:0216/112650.077021:ERROR:scoped_egl_image.cc(23)] Failed to create EGLImage: EGL_SUCCESS
[5899:0216/112650.077049:ERROR:native_pixmap_egl_binding.cc(117)] Unable to initialize binding from pixmap
[5899:0216/112650.077079:ERROR:ozone_image_backing.cc(307)] OzoneImageBacking::ProduceSkiaGanesh failed to create GL representation
[5899:0216/112650.077101:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: OzoneImageBacking
[5899:0216/112650.077151:ERROR:gpu_service_impl.cc(1162)] Exiting GPU process because some drivers can't recover from errors. GPU process will restart shortly.
[5764:0216/112650.193274:ERROR:gpu_process_host.cc(981)] GPU process exited unexpectedly: exit_code=8704
[5764:0216/112650.279832:ERROR:interface_endpoint_client.cc(725)] Message 6 rejected by interface blink.mojom.WidgetHost
[5764:0216/112650.279846:ERROR:interface_endpoint_client.cc(725)] Message 7 rejected by interface blink.mojom.WidgetHost
[5981:0216/112650.288680:ERROR:angle_platform_impl.cc(44)] ImageEGL.cpp:112 (operator()): eglCreateImage failed with 0x00003009
ERR: ImageEGL.cpp:112 (operator()): eglCreateImage failed with 0x00003009
[5981:0216/112650.288723:ERROR:scoped_egl_image.cc(23)] Failed to create EGLImage: EGL_SUCCESS
[5981:0216/112650.288749:ERROR:native_pixmap_egl_binding.cc(117)] Unable to initialize binding from pixmap
[5981:0216/112650.288775:ERROR:ozone_image_backing.cc(307)] OzoneImageBacking::ProduceSkiaGanesh failed to create GL representation
[5981:0216/112650.288796:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: OzoneImageBacking
[5981:0216/112650.288835:ERROR:gpu_service_impl.cc(1162)] Exiting GPU process because some drivers can't recover from errors. GPU process will restart shortly.
[5906:0216/112650.292625:ERROR:command_buffer_proxy_impl.cc(131)] ContextResult::kTransientFailure: Failed to send GpuControl.CreateCommandBuffer.
[5764:0216/112650.294337:ERROR:gpu_process_host.cc(981)] GPU process exited unexpectedly: exit_code=8704
[6032:0216/112650.379589:ERROR:angle_platform_impl.cc(44)] ImageEGL.cpp:112 (operator()): eglCreateImage failed with 0x00003009
ERR: ImageEGL.cpp:112 (operator()): eglCreateImage failed with 0x00003009
[6032:0216/112650.379641:ERROR:scoped_egl_image.cc(23)] Failed to create EGLImage: EGL_SUCCESS
[6032:0216/112650.379686:ERROR:native_pixmap_egl_binding.cc(117)] Unable to initialize binding from pixmap
[6032:0216/112650.379722:ERROR:ozone_image_backing.cc(307)] OzoneImageBacking::ProduceSkiaGanesh failed to create GL representation
[6032:0216/112650.379749:ERROR:shared_image_manager.cc(256)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: OzoneImageBacking
[6032:0216/112650.379813:ERROR:gpu_service_impl.cc(1162)] Exiting GPU process because some drivers can't recover from errors. GPU process will restart shortly.
[5764:0216/112650.386158:ERROR:gpu_process_host.cc(981)] GPU process exited unexpectedly: exit_code=8704
[5906:0216/112650.446486:ERROR:command_buffer_proxy_impl.cc(131)] ContextResult::kTransientFailure: Failed to send GpuControl.CreateCommandBuffer.
```

### Additional context

Upstream issue: https://issues.chromium.org/issues/396434686

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.13, NixOS, 25.05 (Warbler), 25.05.20250213.2ff53fe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.92.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/quasi/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/quasi/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/quasi/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/quasi/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/quasi/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/r7dh04pv6v6hc3w2v97423im7khkgd2s-lix-2.92.0/share`
 - channels(root): `"nixos"`
 - channels(quasi): `""`
 - nixpkgs: `/nix/store/brjzz8wv5k09bq0yrvhc1j4hd8677k21-source`

### Notify maintainers

_No response_

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/382612
