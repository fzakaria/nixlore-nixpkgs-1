From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] miktex: init at 25.2
Date: Fri, 21 Mar 2025 03:52:18 +0000
Message-ID: <391729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391729
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Intro
MiKTeX is a modern TeX distribution for Windows, Linux and macOS.

MiKTeX's integrated package manager installs missing components from the Internet, if required. This allows you to keep your TeX installation as minimal as possible ([“Just enough TeX”](https://miktex.org/kb/just-enough-tex)).

Statefull Location used by original miktex:
- texmf directory:
  UserConfig: $HOME/.miktex/texmfs/config
  UserData: $HOME/.miktex/texmfs/data
  UserInstall: $HOME/.miktex/texmfs/install
  CommonConfig: /var/lib/miktex-texmf
  CommonData: /var/cache/miktex-texmf
  CommonInstall: /usr/local/share/miktex-texmf
- links to miktex exec:
  MIKTEX_SYSTEM_LINK_TARGET_DIR: "/usr/local/bin"
  MIKTEX_USER_LINK_TARGET_DIR: "~/bin"

Modification in nixpkgs#miktex
- texmf directory:
  UserConfig: $HOME/.miktex/texmfs/config
  UserData: $HOME/.miktex/texmfs/data
  UserInstall: $HOME/.miktex/texmfs/install
  CommonConfig: /var/lib/miktex-texmf/config
  CommonData: /var/cache/miktex-texmf
  CommonInstall: /var/lib/miktex-texmf/install
- links to miktex exec:
  MIKTEX_SYSTEM_LINK_TARGET_DIR: $out/bin
  MIKTEX_USER_LINK_TARGET_DIR: $out/bin

# Usage(**IMPORTANT**):
Before startup  run `miktexsetup finish` to generate texmf directory.
you may also want to
 1) run `miktex packages update` to check for updates.
 2) enable automatic package installation: `initexmf --set-config-value '[MPM]AutoInstall=1'`

more information can be found in https://miktex.org/download.
It is recmmend to use miktex in private user mode.

# Limitation
miktex mainly focus on x86-64 platform, some packages are missing on aarch64 platform e.g. biber.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/391729
base-commit: 0d8254fedfa20718a414d3e1a905ed332a4b34f4
