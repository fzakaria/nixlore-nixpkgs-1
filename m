From: "opl-" <opl-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Starting SDDM/KDE Plasma 6 on NVIDIA proprietary driver crashes
Date: Sat, 29 Jun 2024 15:08:13 +0000
Message-ID: <323396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323396
X-GitHub-Login: opl-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Starting SDDM/KDE Plasma 6 on NVIDIA proprietary driver fails, leaving the user looking at the systemd logs in console mode.

Journal contains the following relevant logs:
```
sddm-helper-start-wayland[1970]: "kwin_wayland_drm: Failed to create framebuffer: Invalid argument\n"

sddm-helper-start-wayland[1970]: "DRM kernel driver 'nvidia-drm' in use. NVK requires nouveau.\n"

sddm-helper-start-wayland[1970]: "kwin_scene_opengl: failed to import dmabuf KWin::LinuxDmaBufV1ClientBuffer(0x88ac740)\n"
sddm-helper-start-wayland[1970]: "error in client communication (pid 1981)\n"
sddm-helper-start-wayland[1970]: "[destroyed object]: error 7: importing the supplied dmabufs failed\n"
sddm-helper-start-wayland[1970]: "MESA: error: zink: could not create swapchain\n"
```

### Steps To Reproduce

Here's my best guess for the relevant settings:

```nix
services.displayManager.sddm.enable = true;
services.displayManager.sddm.wayland.enable = true;
services.desktopManager.plasma6.enable = true;
services.xserver.videoDrivers = [ "nvidia" ];
hardware.nvidia.prime.offload.enable = false;
hardware.nvidia.prime.sync.enable = true;
```

### Expected behavior

SDDM greeter starts and allows logging in to start a Wayland session.

### Additional context

The following workaround suggested in [this forum thread](https://discourse.nixos.org/t/nvk-error-when-using-prop-nvidia-drivers/43300/5) fixes the issue:

```nix
# 24.05
hardware.opengl.package = config.hardware.nvidia.package;
# 24.05 unstable (after #320228)
hardware.graphics.package = config.hardware.nvidia.package;
```

Perhaps it should be set by the nvidia module if `hardware.nvidia.prime.enable` is `false`?

### Notify maintainers

@Kiskae

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.6, NixOS, 24.11 (Vicuna), 24.11.20240624.2893f56`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.3`
 - nixpkgs: `/nix/store/bi5zxc0v5g6ylygdwyqzh280sccg3ykb-source`
```

NVIDIA driver version: 550.90.07

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/323396
