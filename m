From: "bashfulrobot" <bashfulrobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Just Perfection Gnome Extension - locks up system on login
Date: Wed, 07 Aug 2024 20:47:14 +0000
Message-ID: <333079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333079
X-GitHub-Login: bashfulrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After updating to gnome-shell v 46.3.1, when I log in, I get a blank screen, and my entire system locks up. I have to force a reboot. I confirmed by disabling all extensions and enabling one by one, and rebooting after each one was re-enabled.

- It locked up so tight that I cannot even get a console; I can "sometimes" SSH in to reboot gracefully.

### Steps To Reproduce
Steps to reproduce the behavior:

I reproduced this on two different systems.

- I built my systems using my flake in [this repo](https://github.com/bashfulrobot/nixos). However, I have disabled just perfection due to the lockup.
- I used the versions that are pulled down with the flake.lock file attached to this issue.
- ran `sudo nixos-rebuild switch --impure --upgrade --flake .#rembot`
- reboot
- login via GDM, press `enter`
- locked screen


### Expected behavior

- Log in and get my desktop.

### Additional context

Other Enabled Extensions

- Can be seen [here](https://github.com/bashfulrobot/nixos/blob/16930de3d12398af02d3928b740123ebd141a656/modules/desktops/gnome/default.nix#L226) in my repo, but at the time:

- "pop-shell@system76.com"
- "window-calls@domandoman.xyz"
- "quick-settings-audio-panel@rayzeq.github.io"
- "bluetooth-quick-connect@bjarosze.gmail.com"
- "solaar-extension@sidevesh"
- "appindicatorsupport@rgcjonas.gmail.com

### Notify maintainers

@honnip 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.44, NixOS, 24.11 (Vicuna), 24.11.20240804.cb9a96f`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/4cpakzyvfw1rmm9v5i3387x6jd2h1v86-source`


dustin@rembot
-------------
OS: NixOS 24.11.20240804.cb9a96f (Vicuna) x86_64
Host: MS-7B85 (1.0)
Bootmgr: Linux Boot Manager - SYSTEMD-BOOTX64.EFI
Kernel: Linux 6.6.44
Init System: systemd 256.2
Display (G34WQC): 3440x1440 @ 144 Hz in 34″ [External]
Monitor (DP-3): 3440x1440 px @ 143.912 Hz - 800x330 mm (34.07 inches, 109.46 ppi)
LM: gdm-password (Wayland)
DE: GNOME 46.3.1
WM: Mutter (Wayland)
Terminal: alacritty 0.13.2
Date & Time: 2024-08-07 13:36:53
Locale: en_CA.UTF-8
Vulkan: 1.3.278 - radv [Mesa 24.1.4]
OpenGL: 4.6 (Compatibility Profile) Mesa 24.1.4

[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333079
