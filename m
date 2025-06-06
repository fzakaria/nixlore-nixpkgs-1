From: "jbiel" <jbiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fwupd-efi: 1.6 -> 1.7
Date: Fri, 06 Jun 2025 21:47:44 +0000
Message-ID: <414593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414593
X-GitHub-Login: jbiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `fwupd-efi` to version `1.7`. The current version (`1.6`) is [not compatible](https://github.com/fwupd/firmware-lenovo/issues/515#issuecomment-2949355743) with `gnu-efi` >= version `4`. In NixOS `25.05` the current version of `gnu-efi` is `4.0.0`, so I believe updating via `fwupdmgr` is mostly broken for people at this time (it was on my Thinkpad.)

Regarding the flag `-Dgenpeimg=disabled` addition, this was [added upstream](https://github.com/fwupd/fwupd-efi/blob/cfd0be286a9b050c1aa4bfa3f0820256903a264a/contrib/fwupd-efi.spec.in#L41) for `1.7` as what appears to be a default. Without it the nix package fails to build due to the missing command `genpeimg`, which seems to be [from here](https://www.mingw-w64.org/tools/genpeimg/) (which is for cross compiling stuff on Windows, so it should be unnecessary.)

Fixes:
https://github.com/fwupd/firmware-lenovo/issues/514
https://github.com/fwupd/firmware-lenovo/issues/515

I will attempt to fulfill the test requirements outlined below and will edit as I have done so. [I used a package overlay](https://github.com/fwupd/firmware-lenovo/issues/515#issuecomment-2950900997) to install version `1.7` locally and was able to successfully update system firmware with that version.

## Things done

- Built on platform(s)
  - [x] x86_64-linux

- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/414593
base-commit: ae91003958555b8b73c17e6536a302ff492c9d04
