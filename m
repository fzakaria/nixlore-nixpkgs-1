From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] dwarf-fortress: update to 50
Date: Sun, 31 Mar 2024 03:39:20 +0000
Message-ID: <300402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300402
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

`This is a pull request. All craftsdwarfship is of the highest quality. It menaces with spikes of Nix and bash. On the pull request are several derivations.`

- [x] Support Dwarf Fortress 50
  - [x] Look at the DF data directory and see if our symlinking approach still works.
  - [x] Fix audio. The library loads but I get nothing...
  - [x] REALLY fix audio [tbd: is there a fix?]
  - [x] Fix dfhack. It compiles but doesn't run.
  - [x] Fix dfhack upstream too, maybe. Their build system tries to download from the internet now and I had to hack around it. (upstream PR: https://github.com/DFHack/dfhack/pull/4418)
  - [x] Add more DF 50 versions.
  - [x] installCheckPhase. This is an extremely complex set of packages!

- [x] Fix Dwarf Fortress Unfuck for DF 0.47 (upstream ticket: https://github.com/svenstaro/dwarf_fortress_unfuck/issues/29). This is not required for DF 50 and above. Neither is TWBT, though we still support it for previous versions.

### How to test

`NIXPKGS_ALLOW_UNFREE=1 nix build .#dwarf-fortress-packages.dwarf-fortress-full --impure -L --show-trace`
`NIXPKGS_ALLOW_UNFREE=1 nix-build -E '(import ./. {}).dwarf-fortress-packages.dwarf-fortress-full.override { dfVersion = "0.47.05"; }' --impure`

Maybe a couple other versions.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [x] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/300402
base-commit: a0c9e3aee1000ac2bfb0e5b98c94c946a5d180a9
