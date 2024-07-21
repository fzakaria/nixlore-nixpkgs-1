From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Graphical freeze on boot
Date: Sun, 21 Jul 2024 19:32:22 +0000
Message-ID: <328972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328972
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The kernel param option introduced in https://github.com/NixOS/nixpkgs/pull/324921 results in my system graphical output freezing on boot.

### Steps To Reproduce

Boot on my config with the newest nixos-unstable.

### Additional context
Journal on non working setup when the screen freezes:
```
Jul 20 20:51:08 desktopnix kernel: nvidia-uvm: Loaded the UVM driver, major device number 234.
Jul 20 20:51:08 desktopnix systemd-modules-load[1623]: Inserted module 'nvidia'
Jul 20 20:51:08 desktopnix (udev-worker)[1838]: nvidia: Process '/nix/store/m101dg80ngyjdb02g6jwy80sr7kzj26g-bash-5.2p26/bin/bash -c 'for i in $(cat /proc/driver/nvidia/gpus/*/infor>
Jul 20 20:51:08 desktopnix systemd-modules-load[1623]: Inserted module 'nvidia_modeset'
Jul 20 20:51:08 desktopnix kernel: nvidia-modeset: Loading NVIDIA Kernel Mode Setting Driver for UNIX platforms  555.58.02  Tue Jun 25 01:10:21 UTC 2024
Jul 20 20:51:08 desktopnix kernel: [drm] [nvidia-drm] [GPU ID 0x00000100] Loading driver
Jul 20 20:51:09 desktopnix kernel: [drm] Initialized nvidia-drm 0.0.0 20160202 for 0000:01:00.0 on minor 1
Jul 20 20:51:09 desktopnix kernel: Console: switching to colour dummy device 80x25
Jul 20 20:51:09 desktopnix kernel: nvidia 0000:01:00.0: vgaarb: deactivate vga console
Jul 20 20:51:09 desktopnix kernel: fbcon: nvidia-drmdrmfb (fb0) is primary device
Jul 20 20:51:09 desktopnix kernel: Console: switching to colour frame buffer device 240x67
Jul 20 20:51:09 desktopnix kernel: nvidia 0000:01:00.0: [drm] fb0: nvidia-drmdrmfb frame buffer device
Jul 20 20:51:09 desktopnix systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
Jul 20 20:51:09 desktopnix systemd[1]: Stopped Virtual Console Setup.
Jul 20 20:51:09 desktopnix systemd[1]: Stopping Virtual Console Setup...
Jul 20 20:51:09 desktopnix systemd[1]: Starting Virtual Console Setup...
Jul 20 20:51:09 desktopnix systemd-modules-load[1623]: Inserted module 'nvidia_drm'
```

Journal on working boot:
```
Jul 21 19:34:27 desktopnix systemd[1]: Started Load/Save RF Kill Switch Status.
Jul 21 19:34:27 desktopnix kernel: nvidia-uvm: Loaded the UVM driver, major device number 234.
Jul 21 19:34:27 desktopnix systemd-modules-load[1621]: Inserted module 'nvidia'
Jul 21 19:34:27 desktopnix (udev-worker)[1757]: nvidia: Process '/nix/store/m101dg80ngyjdb02g6jwy80sr7kzj26g-bash-5.2p26/bin/bash -c 'for i in $(cat /proc/driver/nvidia/gpus/*/infor>
Jul 21 19:34:27 desktopnix kernel: nvidia-modeset: Loading NVIDIA Kernel Mode Setting Driver for UNIX platforms  555.58.02  Tue Jun 25 01:10:21 UTC 2024
Jul 21 19:34:27 desktopnix systemd-modules-load[1621]: Inserted module 'nvidia_modeset'
Jul 21 19:34:27 desktopnix kernel: [drm] [nvidia-drm] [GPU ID 0x00000100] Loading driver
Jul 21 19:34:28 desktopnix kernel: [drm] Initialized nvidia-drm 0.0.0 20160202 for 0000:01:00.0 on minor 1
Jul 21 19:34:28 desktopnix systemd-modules-load[1621]: Inserted module 'nvidia_drm'
Jul 21 19:34:28 desktopnix systemd-modules-load[1621]: Inserted module 'uinput'
```


### Notify maintainers

@CobaltCause

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.8.12, NixOS, 24.11 (Vicuna), 24.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/run/current-system/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/328972
