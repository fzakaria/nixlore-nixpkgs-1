From: "reinux" <reinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wayland QT_QPA_PLATFORM variable format appears to incorrectly use commas instead of semicolons
Date: Mon, 24 Jun 2024 11:14:53 +0000
Message-ID: <322153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322153
X-GitHub-Login: reinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Several of my QT packages (OpenSCAD, Dolphin) have stopped working on Hyprland without them having the QT_QPA_PLATFORM variable overriden.

QT_QPA_PLATFORM is `wayland,xcb` on my system, for whatever reason. It should be `wayland;xcb`. 

### Steps To Reproduce
Steps to reproduce the behavior:
On Wayland (hyprland in my case): 

```
rei@oden ~/nixos (master)> nix-shell -p dolphin --run dolphin
qt.qpa.plugin: Could not find the Qt platform plugin "wayland,xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

/tmp/nix-shell-1457319-0/rc: line 3: 1461124 Aborted                 (core dumped) dolphin
```

However, set `QT_QPA_PLATFORM='wayland;xcb'` as per the [Arch Wayland docs](https://wiki.archlinux.org/title/Wayland), and it runs just fine.

### Expected behavior
Concatenate platforms using semicolon instead of comma

### Notify maintainers
@milahu @NickCao @LunNova 
(I'm not sure if this is a QT issue or a Wayland issue; apologies if this is incorrect)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
rei@oden ~/nixos (master) [SIGABRT]> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.33, NixOS, 24.11 (Vicuna), 24.11.20240613.e9ee548`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/qqwr649pc0qprc9lw2fmdsi1km6p7q2h-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322153
