From: "robertodr" <robertodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zoom-us can't find xdg-desktop-portal
Date: Wed, 27 Nov 2024 09:06:17 +0000
Message-ID: <359533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359533
X-GitHub-Login: robertodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The latest version of zoom-us should have solved screensharing issues on Wayland https://github.com/NixOS/nixpkgs/pull/357599

However, I'm using Hyprland and when trying to open a screenshare, I get a notice to either switch to X11 or install one of `xdg-desktop-portal` or `xdg-desktop-portal-kde`. Both are already installed though.

Looking at the zoom logs I see:
```
XDG_CURRENT_DESKTOP = Hyprland;   GDMSESSION = ;   XDG_SESSION_TYPE = wayland
ls: cannot access '/usr/share/xdg-desktop-portal/portals/': No such file or directory
[xdg-desktop-portal info]:
   can not find 'xdg-desktop-portal' command
   can not find 'xdg-desktop-portal-gnome' command
   can not find 'xdg-desktop-portal-gtk' command
   can not find 'xdg-desktop-portal-hyprland' command
   can not find 'xdg-desktop-portal-kde' command
   can not find 'xdg-desktop-portal-lxqt' command
   can not find 'xdg-desktop-portal-wlr' command
   can not find 'xdg-desktop-portal-xapp' command
[portal info] :
[pipewire info] :
   pipewire
   Compiled with libpipewire 1.0.9
   Linked with libpipewire 1.2.6
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. Install Zoom from unstable
2. Open Zoom
3. Click to start a screenshare

## Expected behavior

I think this is a problem with Zoom looking for things in hard-coded locations. Maybe it's possible to make it work by symlinking?

## Screenshots

## Additional context

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.8, NixOS, 24.05 (Uakari), 24.05.20241116.e8c38b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/ly4s3hw35dd1c2vsd694y2715pc1d2c1-source`
```
## Notify maintainers

@danbst @tadfisher

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359533
