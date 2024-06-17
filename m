From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: waybar with evdevSupport = false
Date: Mon, 17 Jun 2024 10:01:48 +0000
Message-ID: <320499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320499
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `pkgs.waybar.override { evdevSupport = false; }`

### Build log

https://gist.github.com/LordMZTE/eb5686edc6a8bcc03dc4c89b8c293dc9

### Additional context

Checking waybar's `meson.build`, it appears that fixing this would just be a case of passing `libevdev` in `mesonFlags`.

### Notify maintainers

@FlorianFranzen
@lovesegfault
@minijackson
@rodrgz
@Synthetica9
@khaneliman

### Metadata
```console
[lordmzte@mzte:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.11 (Vicuña), 24.11.20240612.57d6973`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/dydg48djlykksz8cxq0xjplyxpa9pvf4-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/320499
