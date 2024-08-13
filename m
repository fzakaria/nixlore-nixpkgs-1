From: "HippieMitch" <HippieMitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vimPlugins.rustaceanvim due to Lua module dependency dkjson hash mismatch.
Date: Tue, 13 Aug 2024 14:03:55 +0000
Message-ID: <334393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334393
X-GitHub-Login: HippieMitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior (on a flake-based system):
1. Switch to the nixos-unstable branch.
1. Add pkgs.vimPlugins.rustaceanvim to NixOS configuration.
1. Update flake.lock file for nixos-unstable.
2. Perform a nixos-rebuild switch.

### Build log
```
 dkjson-2.8.tar.gz failed with hash mismatch after ⏱ 0s

┏━ 1 Errors:
┃ error: hash mismatch in fixed-output derivation '/nix/store/jl63hzr355zarhjlr50v887giyq8062n-dkjson-2.8.tar.g…
┃          specified: sha256-CfpgoEECteMiqwa51Zt6oPKcChnHVCFfikHzoWT5SUs=
┃             got:    sha256-JOjNO+uRwchh63uz+8m9QYu/+a1KpdBHGBYlgjajFTI=
```
### Extra Info
The issue appears to be from the dkjson lua module dependency and may be affecting other packages.

### Notify maintainers

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.4-cachyos, NixOS, 24.11 (Vicuna), 24.11.20240811.a58bc8a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/h60m1fwahjd2mv6gsg77ji3vb4gpj4dk-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334393
