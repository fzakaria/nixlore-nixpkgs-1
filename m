From: "fccapria" <fccapria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: sandbar
Date: Sat, 13 Apr 2024 10:09:36 +0000
Message-ID: <303806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303806
X-GitHub-Login: fccapria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *sandbar* (a package that i wuold merge in nixpkgs)

### Build log
```
Running phase: buildPhase
make: pkg-config: No such file or directory
make: pkg-config: No such file or directory
client-header /stable/xdg-shell/xdg-shell.xml xdg-shell-protocol.h
make: client-header: No such file or directory
make: *** [Makefile:18: xdg-shell-protocol.h] Error 127
```
### Additional context
Hi! I hope this is the right label for this issue..
I'm new in Nix and I'm trying to develop the Nix derivation of sandbar (a wayland bar for the river window manager).
During the build phase I encounter this error. I've built this software on nix without the derivation (using a nix-shell with the dependencies) and it worked. I don't know why I create the derivation there is this error.
I've added pkg-config, wayland, wayland-protocols and wayland-scanner (required for that line) but it doesn't work.

This is the line in the Makefile:
```
xdg-shell-protocol.h:
        $(WAYLAND_SCANNER) client-header $(WAYLAND_PROTOCOLS)/stable/xdg-shell/xdg-shell.xml $@
```
### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.80, NixOS, 23.11 (Tapir), 23.11.5097.880992dcc006`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303806
