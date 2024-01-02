From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Phosh runs on top of Steam
Date: Tue, 02 Jan 2024 06:23:40 +0000
Message-ID: <278204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278204
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm trying different desktop sessions to use in conjunction with Steam.  (I'm using the [Jovian flake](https://github.com/Jovian-Experiments/Jovian-NixOS)).

Other sessions like `plasma-mobile` or `gnome` can be passed into `jovian.steam.desktopSession`.  Steam+`gamescope` will autostart, but you can exit from Steam to your desktop session.

Phosh takes over the whole screen as soon as your flake rebuilds.  It doesn't play nicely with the surrounding system.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add Phosh to your flake:
```nix
    services.xserver.desktopManager.phosh = {
      enable = true;
      user = config.mainUser.userName;
      group = "users";
    };
```
### Expected behavior
Phosh doesn't autostart unless an option like `services.xserver.displayManager.gdm.enable` is set, and plays nicely with other sessions like `gamescope`.

### Actual behavior
Phosh takes over the entire screen as soon as the flake rebuilds.  I can hear Steam running in the background, but I can't access it.

### Additional context
I think the problem is that it's being [run by `systemd`](https://github.com/NixOS/nixpkgs/blob/12de57585a8996c2edd17b41cdd3dc95424805be/nixos/modules/services/x11/desktop-managers/phosh.nix#L165) instead of exposing `config.passthru.providedSessions` like the [other compositors do](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20passthru.providedSessions&type=code).

### Notify maintainers
@zhaofengli @tomfitzhenry @masipcat

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.2, NixOS, 24.05 (Uakari), 24.05.20240102.2e5d2c5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278204
