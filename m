From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/xen: init guest-agent module
Date: Wed, 11 Sep 2024 01:02:09 +0000
Message-ID: <341129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341129
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Turns the profile meant for Xen guests into a proper module that can be enabled as an option.
We also enable it by default on the graphical ISO and differentiate the wording of the `xe-guest-agent` module, which is the Citrix XenServer guest utilities.

This is based on @matdibu's previous work.

A lot of testing is required before this can be merged. Any and all testers are welcome to help us out!

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- Tested, as applicable: Invalid
  - We desperately need an automated testing suite. Manual testing has revealed no issues when providing a separately-built kernel and starting the NixOS activation script from the hypervisor.
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 341129"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of ISO images, HVM domains and PV/PVH domains
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/341129
base-commit: 34cc90edcfb4a139fa8dccc8608807dea705436c
