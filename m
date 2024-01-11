From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgs/README.md: Clarify versioning on projects lacking proper releases
Date: Thu, 11 Jan 2024 16:46:10 +0000
Message-ID: <280312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280312
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

https://github.com/NixOS/nixpkgs/pull/234201 updated our coding conventions for unstable package versions to a compromise between the previous status quo and the RFCs that were trying to overhaul our versioning schema.

The updated guideline however lacks a detail that those RFCs were trying to address: What to do when a project has no previous releases. Currently, this is just not being addressed by the guideline.

This adds a guideline for this situation: If the project has no previous release versions, or uses an incompatible tagging system, use `0`.

---

Examples, based on software I'm aware of & whose packages I maintain:

- The [Miriway Wayland compositor](https://github.com/Miriway/Miriway) has no tags. The current convention does not explain what to do in this situation with a commit dated 2024-01-11.

  Proposition: `version = "0-unstable-2024-01-11"`

- The [OpenWatcom V2.0 cross-compiler suite](https://github.com/open-watcom/open-watcom-v2) has many tags, but doesn't really have proper releases either. There are tags like `Last-CI-build`, `Current-build` and `Coverity-scan` which are deleted & re-tagged on a daily basis, and monthly `YYYY-MM-DD-Build` tags which don't really match what we expect from a release version and aren't real releases. A commit dated 2024-01-11 would, if we taught our automation to ignore the fully number-less daily tags, be turned into `2024-01-01-Build-unstable-2024-01-11`.

  Proposition: `version = "0-unstable-2024-01-11"`

CCs:

@7c6f434c, author of #234201 which added the guideline
@rhendric @AndersonTorres @fricklerhandwerk, gave approvals on the above PR
@lilyinstarlight, we discussed this on matrix

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/280312
base-commit: 4d2e0894f3ae4b50237cd33d133238e36d9a6c78
