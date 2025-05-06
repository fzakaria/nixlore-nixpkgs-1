From: "watwea-heaviside" <watwea-heaviside@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.sdwire: init
Date: Tue, 06 May 2025 17:24:46 +0000
Message-ID: <404689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404689
X-GitHub-Login: watwea-heaviside
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the `sdwire-cli` and `adafruit-board-toolkit` (dependency for sdwire) python package(s).

Result of running to list the connected SDWire3 on a Linux NixOS laptop:
```
$ sudo nix run /data/awatwe/sources/forks/nixpkgs/#python3Packages.sdwire -- --debug list
Serial			Product Info		Block Dev
20120501030900000:1.108	[0bda::0316]		/dev/sda

$ lsblk | grep sda
sda                                             8:0    1  29.7G  0 disk
├─sda1                                          8:1    1    32M  0 part  /run/media/awatwe/BOOT
└─sda2                                          8:2    1   3.7G  0 part  /run/media/awatwe/rootfs

$ sudo nix run /data/awatwe/sources/forks/nixpkgs/#python3Packages.sdwire -- --debug switch target
INFO:sdwire.backend.utils:1 sdwire/sdwirec device detected

$ lsblk | grep sda

$ sudo nix run /data/awatwe/sources/forks/nixpkgs/#python3Packages.sdwire -- --debug switch host
INFO:sdwire.backend.utils:1 sdwire/sdwirec device detected

$ lsblk | grep sda
sda                                             8:0    1  29.7G  0 disk
├─sda1                                          8:1    1    32M  0 part  /run/media/awatwe/BOOT
└─sda2                                          8:2    1   3.7G  0 part  /run/media/awatwe/rootfs

$ sudo nix run /data/awatwe/sources/forks/nixpkgs/#python3Packages.sdwire -- --debug list
Serial			Product Info		Block Dev
20120501030900000:1.108	[0bda::0316]		/dev/sda
```
## Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [X] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/404689
base-commit: 3fd3d5bc7bbfed0386efe38b8dfe9f11065ecbb6
