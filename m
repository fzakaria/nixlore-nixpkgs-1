From: "jdev082" <jdev082@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sddm: black screen on nvidia with kernel 6.12
Date: Fri, 22 Nov 2024 22:17:53 +0000
Message-ID: <358262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358262
X-GitHub-Login: jdev082
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
Upon booting, SDDM fails to load/ display properly with any kernel 6.9 or later.
## Steps To Reproduce
Attempt to boot a NixOS system with SDDM as the display manager on a kernel 6.12 on NVIDIA
## Expected behavior
SDDM displays properly.
## System Info, Logs, and Relevant Configs
**Note: I have a 10 series NVIDIA card, not supported by nvidia open**
NVIDIA Driver Version: 565.57.01 (has also been tested previously back when 6.9 was the latest kernel)
Linux Version: 6.12.0
SDDM Version: 0.21.0

NVIDIA Config:
```nix
{ config, ... }:

{

  # NVIDIA
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    # driSupport = true;
    # driSupport32Bit = true;
  };

  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = true;
    powerManagement.finegrained = false;
    open = false;
    nvidiaSettings = true;
  };

  hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.beta;
}
```

Plasma + SDDM Config
```nix
{ ... }:

{
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };
  services.desktopManager.plasma6.enable = true;
}
```

Here's the error:
```
$ journalctl | grep sddm-helper | grep "Nov 21"
Nov 21 17:04:14 pc sddm-helper-start-wayland[1083]: Starting Wayland process "/nix/store/d6qa4ihkqdnpxfhqpg85ixh5n5dbmp3b-kwin-6.2.3/bin/kwin_wayland --no-global-shortcuts --no-kactivities --no-lockscreen --locale1" "sddm"
Nov 21 17:04:14 pc sddm-helper-start-wayland[1083]: started succesfully "/nix/store/d6qa4ihkqdnpxfhqpg85ixh5n5dbmp3b-kwin-6.2.3/bin/kwin_wayland --no-global-shortcuts --no-kactivities --no-lockscreen --locale1"
Nov 21 17:04:14 pc sddm-helper-start-wayland[1083]: Directory "/run/user/175" has changed, checking for Wayland socket
Nov 21 17:04:16 pc sddm-helper-start-wayland[1083]: "No backend specified, automatically choosing drm\n"
Nov 21 17:04:16 pc sddm-helper-start-wayland[1083]: Directory "/run/user/175" has changed, checking for Wayland socket
Nov 21 17:04:16 pc sddm-helper-start-wayland[1083]: Found Wayland socket "/run/user/175/wayland-0"
Nov 21 17:04:16 pc sddm-helper-start-wayland[1083]: "Accepting client connections on sockets: QList(\"wayland-0\")\n"
Nov 21 17:04:16 pc sddm-helper-start-wayland[1083]: "kwin_core: Failed to open /dev/dri/card0 device (Invalid argument)\nkwin_wayland_drm: failed to open drm device at \"/dev/dri/card0\"\nkwin_wayland_drm: No suitable DRM devices have been found\n"
Nov 21 17:04:16 pc sddm-helper-start-wayland[1083]: wayland compositor finished 1 QProcess::NormalExit
Nov 21 17:04:16 pc sddm-helper-start-wayland[1083]: quitting helper-start-wayland
Nov 21 17:04:16 pc sddm-helper-start-wayland[1083]: Stopping... "/nix/store/5gbbzwl7kd3d498hpj98yl15wk9i5mah-sddm-wrapped/bin/sddm-greeter-qt6"
Nov 21 17:04:16 pc sddm-helper-start-wayland[1083]: wayland greeter finished 15 QProcess::CrashExit
Nov 21 17:04:16 pc sddm-helper-start-wayland[1083]: quitting helper-start-wayland
Nov 21 17:04:16 pc sddm-helper[1069]: [PAM] Closing session
Nov 21 17:04:16 pc sddm-helper[1069]: pam_systemd(sddm-greeter:session): New sd-bus connection (system-bus-pam-systemd-1069) opened.
Nov 21 17:04:16 pc sddm-helper[1069]: [PAM] Ended.
Nov 21 17:04:16 pc sddm[1067]: Auth: sddm-helper exited successfully
Nov 21 17:33:59 pc sddm-helper[1034]: Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Nov 21 17:33:59 pc sddm-helper[1034]: [PAM] Starting...
Nov 21 17:33:59 pc sddm-helper[1034]: [PAM] Authenticating...
Nov 21 17:33:59 pc sddm-helper[1034]: [PAM] returning.
Nov 21 17:33:59 pc sddm-helper[1034]: pam_systemd(sddm-greeter:session): New sd-bus connection (system-bus-pam-systemd-1034) opened.
Nov 21 17:33:59 pc sddm-helper[1048]: Jumping to VT 7
Nov 21 17:33:59 pc sddm-helper[1048]: VT mode didn't need to be fixed
```
## Additional Notes
https://github.com/NixOS/nixpkgs/issues/355533 seems similar at first but it doesn't seem to be the same issue.
## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.62, NixOS, 25.05 (Warbler), 25.05.20241119.23e89b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source`
```
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358262
