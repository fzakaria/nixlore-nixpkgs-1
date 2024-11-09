From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/34] WIP: archivebox: 0.7.2 -> 0.8.6rc3; nixos/archivebox: init
Date: Sat, 09 Nov 2024 20:02:07 +0000
Message-ID: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: This PR is currently in draft state to get feedback about it. This is not ready to merge.

The plan is to merge this for the NixOS 25.05 release at the earliest, this is a breaking change so it will not be backported to 24.11.

See the upstream changelogs for all the changes between the current 0.7.2 and today:
* https://github.com/ArchiveBox/ArchiveBox/releases/tag/v0.8.0-rc
* https://github.com/ArchiveBox/ArchiveBox/releases/tag/v0.8.2-rc
* https://github.com/ArchiveBox/ArchiveBox/releases/tag/v0.8.3-rc
* https://github.com/ArchiveBox/ArchiveBox/releases/tag/v0.8.4-rc
* https://github.com/ArchiveBox/ArchiveBox/releases/tag/v0.8.5-rc

## Things done

Tasks to finish before merge(vague order, not required in this order):
- [x] Package all dependencies
- [x] Upgrade package to latest
- [ ] Create NixOS module
- [ ] Create tests for the module
- [ ] Release notes
- [ ] Deploy it on a test system and ensure it works

Folks building/testing this on non-`x86_64-linux` machines would be appreciated, I only have access to `x86_64-linux` myself.

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux (thanks `@mweinelt`!)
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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/354836
base-commit: a82300800653417d6f42797635b05cd1114f2949
