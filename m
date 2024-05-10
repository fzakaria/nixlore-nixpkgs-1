From: "ailelix" <ailelix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Synology Client: Needing rewrapping with wrapQtAppsHook
Date: Fri, 10 May 2024 06:03:40 +0000
Message-ID: <310505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310505
X-GitHub-Login: ailelix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Launching Synology Drive Client with fuzzel app launcher, nothing happens

Launching in terminal, it printed
```
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: xcb.
```
I guess it could be fixed with the new wrapQtAppsHook

### Steps To Reproduce

1. NixOS Setup with: ([MyDotfiles](https://github.com/ailelix/MyNixOS))
> Hyprland with xwayland
> Hyprland ENVs on QT:
> > "QT_AUTO_SCREEN_SCALE_FACTOR, 1"
> > "QT_QPA_PLATFORM, wayland"
> > "QT_WAYLAND_DISABLE_WINDOWDECORATION, 1"

2. Launching Synology Drive Client

### Expected behavior
A normal synology drive client would start

### Notify maintainers

@jcouyang @MoritzBoehme

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.9, NixOS, 24.05 (Uakari), 24.05.20240507.b211b39`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/f0ssy3p6898x9k880l23mhd0fl6rvrb2-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310505
