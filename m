From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Recent revision broken sway while WLR_RENDER=vulkan
Date: Fri, 06 Sep 2024 14:56:16 +0000
Message-ID: <340114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340114
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm on `nixos-unstable-small` and upgraded today and found that sway start with `WLR_RENDERER=vulkan` only has blank and a cursor left on the screen, which is not in previous nixpkgs revision. [here](https://github.com/oluceps/nixos-config/commit/f3f2f189b452adefd2751ef8ab93ff13371f33bf) is my upgrade commit.

This happened in both `stable kernel` (default) and `latest kernel` (pkgs.linuxPackages_latest), in both sway `1.9` (version in nixpkgs) and `1.10-dev` (from `nixpkgs-wayland` overlay)， permutations and combinations all produced that.

There's sway debug log while blank screen (set WLR_RENDERER): https://pb.nyaw.xyz/one-tarpon.txt
Sway debug log while normally work (unset WLR_RENDERER): https://pb.nyaw.xyz/prompt-raccoon.txt (expr 30d)

### Expected behavior
Normally work while set `WLR_RENDERER=vulkan` as before.

### Additional

FWIW my nixos config https://github.com/oluceps/nixos-config/tree/trival/hosts/kaambl

### Notify maintainers
@primeos  @Synthetica9 @colemickens

### Metadata
```console
> nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.8, NixOS, 24.11 (Vicuna), 24.11.20240905.8b16862`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.92.0-dev-pre20240903-72589e7
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/elen/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/elen/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/elen/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/elen/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/elen/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/71l4pnxiirnn91pgwj49rsq05kdw1bzj-lix-2.92.0-dev-pre20240903-72589e7/share`
 - nixpkgs: `/nix/store/r1gzri19ghj6c4xvzz0bqs6r5hy3jklv-3fbs2i8q8954fggv6fv86n043w41s86a-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340114
