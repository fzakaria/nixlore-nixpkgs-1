From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix services.xserver.displayManager Warnings for VBox Appliance
Date: Tue, 16 Apr 2024 11:50:08 +0000
Message-ID: <304530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304530
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR fixes all warnings when building the VirtualBox Appliance:
```shell
$ nix-instantiate ./nixos/release.nix -A ova.x86_64-linux
trace: warning: The option `services.xserver.displayManager.sddm.enable' defined in `/home/julian/src/own/nixpkgs/nixos/modules/profiles/graphical.nix' has been renamed to `services.displayManager.sddm.enable'.
trace: warning: The option `services.xserver.displayManager.sddm.autoLogin.relogin' defined in `/home/julian/src/own/nixpkgs/nixos/modules/profiles/demo.nix' has been renamed to `services.displayManager.sddm.autoLogin.relogin'.
trace: warning: The option `services.xserver.displayManager.autoLogin' defined in `/home/julian/src/own/nixpkgs/nixos/modules/profiles/demo.nix' has been renamed to `services.displayManager.autoLogin'.

Warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/lf52ldkiy0dgdxf3kpmqg81qjvnc24fm-nixos-ova-24.05pre130979.gfedcba-x86_64-linux.drv
```
After:
```shell
❯ nix-instantiate ./nixos/release.nix -A ova.x86_64-linux 
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/7j98z3yzjfljxgp3vm8401c244ks95w0-nixos-ova-24.05pre130979.gfedcba-x86_64-linux.drv
```
There are no functional changes here.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/304530
base-commit: f66faca8f4fbff1feed546ac7f227b0c15907e92
