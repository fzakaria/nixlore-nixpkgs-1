From: "alexyao2015" <alexyao2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma 6 External Display Hard Lockup
Date: Wed, 16 Oct 2024 04:38:50 +0000
Message-ID: <348953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348953
X-GitHub-Login: alexyao2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have plasma6 enabled with Wayland on NixOS 24.05.20241007.1bfbbbe.

The below steps causes a full hard display lockup that requires a hard reboot (press and hold power button). I've observed that the processes continue running in the background (e.g. audio from video continues playing) even while the display, mouse, and keyboard (not even caps/num lock work) are completely frozen. Sysrq commands also do not function in this state. 

I have reproduced this on two different laptop models (LG Gram 16Z90S and HP ProBook 455 G9) both on NixOS. I have tried Solus linux with plasma 6.1.5 and do not see this issue either. Additionally, I have upgrade to nix unstable and also continue to see this same issue. 

### Steps To Reproduce
0. Use wayland. This does not occur in x11.
1. Attach external display to laptop. I am using an HDMI cable.
2. Disable all other displays in kde using "Display Configuration"
3. Unplug HDMI cable from laptop.
4. Plug HDMI cable back in.
5. Attempt to drag an existing window or open a new window and drag it. Specifically dragging the window is what causes the hard lockup.

### Expected behavior
No hard lockup/freezing

### Additional context

Ref: https://bugs.kde.org/show_bug.cgi?id=494619

Nix config

```
services.xserver.enable = false;
services.displayManager.sddm.enable = true;
services.desktopManager.plasma6.enable = true;
services.displayManager.defaultSession = "plasma";
services.displayManager.sddm.wayland.enable = true;
```

### Notify maintainers

@K900 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.14, NixOS, 24.05 (Uakari), 24.05.20241014.c0b1da3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/wdk3xa0vwx7swjdl1samf1bccvyyzfc1-source`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348953
