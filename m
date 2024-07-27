From: "werner291" <werner291@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing icons in Gajim
Date: Sat, 27 Jul 2024 21:01:51 +0000
Message-ID: <330506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330506
X-GitHub-Login: werner291
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

There are icons missing in Gajim.

The one appearing in the screenshot should be `user-info-symbolic` which is found in the `gnome-icon-theme-symbolic` package.

It was not in nixpkgs, but I *believe* I got a package compiling?

See: https://github.com/werner291/nixpkgs/tree/master/pkgs/data/icons/gnome-icon-theme-symbolic

Following the lead of the Arch Linux package of the same name, I added this `env.GTK_UPDATE_ICON_CACHE = "${coreutils}/bin/true";` horrible hack to patch out the `gtk-update-icon-cache` because that pack doesn't have a theme index, whatever that might be.

Unfortunately, the icons don't appear in Gajim despite adding that to the build-inputs... I'm stuck at that point. (I suspect my "hack" broke it; I'm kinda just doing what Arch did)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set up a NixOS system with Plasma 5 and Gajim.

### Expected behavior

Icons show up.

### Screenshots

![image](https://github.com/user-attachments/assets/d3f9a436-dea8-4c41-a01d-ab045f47473c)

### Additional context
Add any other context about the problem here.

### Notify maintainers

@abbradar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.34, NixOS, 24.11 (Vicuna), 24.11.20240620.d603719`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/xfpiyfgf6y30fxk5ngv0cjn474qfr3sj-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330506
