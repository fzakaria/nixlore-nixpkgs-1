From: "benbot" <benbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidiaPackages.stable: Pageflip timeout bug in this driver
Date: Fri, 07 Mar 2025 17:33:18 +0000
Message-ID: <387969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387969
X-GitHub-Login: benbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When waking up my computer (and in a few other scenarios) the 2nd monitor is blank and the entire system is stuck.

After forcing a reboot I can see "Pageflip timed out! This is a bug in the nvidia-drm kernel driver" in the journalctl logs from the last session.

Idk what is normally done here, but it's unfortunate that `stable` `latest` and `beta` nvidia packages all point to the same version

### Steps to reproduce

use plasma with the 570.124 nvidia drivers.

have your computer turn off the screens and lock (after a few mins)

observe it break when you try to wake it back up

### Expected behaviour

It doesn't break

### Screenshots

N/A

### Relevant log output

```console
Mar 07 12:15:44 darch kernel: usb 3-2.2.4: reset high-speed USB device number 6 using xhci_hcd
Mar 07 12:15:45 darch kwin_wayland[2405]: kwin_wayland_drm: Pageflip timed out! This is a bug in the nvidia-drm kernel driver
Mar 07 12:15:45 darch kwin_wayland[2405]: kwin_wayland_drm: Please report this at https://forums.developer.nvidia.com/c/gpu-graphics/linux
Mar 07 12:15:45 darch kwin_wayland[2405]: kwin_wayland_drm: With the output of 'sudo dmesg' and 'journalctl --user-unit plasma-kwin_wayland --boot 0'
Mar 07 12:15:46 darch kwin_wayland[2405]: kwin_wayland_drm: Pageflip timed out! This is a bug in the nvidia-drm kernel driver
Mar 07 12:15:46 darch kwin_wayland[2405]: kwin_wayland_drm: Please report this at https://forums.developer.nvidia.com/c/gpu-graphics/linux
Mar 07 12:15:46 darch kwin_wayland[2405]: kwin_wayland_drm: With the output of 'sudo dmesg' and 'journalctl --user-unit plasma-kwin_wayland --boot 0'
Mar 07 12:15:47 darch kwin_wayland[2405]: kwin_wayland_drm: Pageflip timed out! This is a bug in the nvidia-drm kernel driver
Mar 07 12:15:47 darch kwin_wayland[2405]: kwin_wayland_drm: Please report this at https://forums.developer.nvidia.com/c/gpu-graphics/linux
Mar 07 12:15:47 darch kwin_wayland[2405]: kwin_wayland_drm: With the output of 'sudo dmesg' and 'journalctl --user-unit plasma-kwin_wayland --boot 0'
```

### Additional context

Seems to be a known bug in this driver: https://forums.developer.nvidia.com/t/2nd-monitor-frozen-recent-freezing/325588

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.5, NixOS, 25.05 (Warbler), 25.05.20250303.02032da`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/crrwsv142k1vkwdba7q26y73760n4bll-source`

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/387969
