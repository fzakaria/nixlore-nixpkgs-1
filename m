From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/21] treewide: Fix some unstableGitUpdater users
Date: Sun, 05 May 2024 20:48:21 +0000
Message-ID: <309375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309375
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

#280501 now makes `unstableGitUpdater` produce versions that match our desired unstable version schema. Start fixing the versions of packages that use it, and their `unstableGitUpdater` arguments as needed.

Tackling abunch of mostly self-contained packages here. The only directory left after this from the initial treewide PR is `pkgs/development/libraries`, where I expect the amount of rebuilds to shoot up abit. Checked running the update script of everything, which results in either the same version & revs as corrected here, or newer versions.

I *think* the `klipper-*` failures are also present on [Hydra](https://hydra.nixos.org/eval/1806092?filter=klipper&compare=1806084), though the only information there is that the output limit was exceeded? Failure from the review reproduces locally on master at least: [klipper-firmware-mcu-0.12.0-unstable-2024-04-20.log](https://github.com/NixOS/nixpkgs/files/15213746/klipper-firmware-mcu-0.12.0-unstable-2024-04-20.log)

(If you wish to run the review locally, then I *really* recommend excluding `open-watcom-v2*` from it. It's a very slow, single-core build with a very low impact. As its package maintainer feel free to not waste your time on it :slightly_smiling_face:)

---

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- c0

  2 packages failed to build:

- klipper-firmware
- klipper-flash

  31 packages built:

- bloat
- dracula-theme
- femtolisp
- heroic
- heroic-unwrapped
- klipper
- material-kwin-decoration
- moonraker
- nelua
- nile
- nile.dist
- nixos-bgrt-plymouth
- nushellPlugins.net
- pantheon.file-roller-contract
- postgresql12JitPackages.pgjwt (postgresql13JitPackages.pgjwt ,postgresql14JitPackages.pgjwt ,postgresql15JitPackages.pgjwt ,postgresql16JitPackages.pgjwt)
- postgresql12JitPackages.tds_fdw
- postgresql12Packages.pgjwt (postgresql13Packages.pgjwt ,postgresql14Packages.pgjwt ,postgresql15Packages.pgjwt ,postgresql16Packages.pgjwt)
- postgresql12Packages.tds_fdw
- postgresql13JitPackages.tds_fdw
- postgresql13Packages.tds_fdw
- postgresql14JitPackages.tds_fdw
- postgresql14Packages.tds_fdw
- postgresql15JitPackages.tds_fdw
- postgresql15Packages.tds_fdw
- postgresql16JitPackages.tds_fdw
- postgresql16Packages.tds_fdw
- rc-9front
- scheme-manpages
- wingpanel-indicator-ayatana
- zig-shell-completions
- zsh-prezto

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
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
GitHub: https://github.com/NixOS/nixpkgs/pull/309375
base-commit: d08464bded1d07f9f442aac20fb9c9439f3b82c1
