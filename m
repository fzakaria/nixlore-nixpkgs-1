From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox does not use dbus notifications under wayland
Date: Wed, 03 Apr 2024 21:38:19 +0000
Message-ID: <301362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301362
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
when using sway and mako, firefox uses it's own notification system instead of using mako via dbus.

this is very annoying, as these notification windows don't work properly with a tiling window manager.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install sway and firefox (i have them installed as system packages from the latest nixos stable)
2. install mako (i have it installed as a user package, from the system channel)
3. start sway
4. start mako
5. start firefox
6. (optional) use notify-send to verify mako is working correctly
7. go to https://www.bennish.net/web-notifications.html
8. click "Authorize"
9. click "Show"
10. the notification will show up in a full window that takes up half of your screen instead of

### Expected behavior
the notification should go through mako, or at the very least the firefox notifications should not take up half the screen.

### Notify maintainers
firefox: @lovesegfault @mweinelt
sway: @primeos @Synthetica9
mako: @dywedir @Synthetica9

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.4, NixOS, 23.11 (Tapir), 23.11.5742.219951b495fc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(binarycat): `"stable-23.05, unstable"`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301362
