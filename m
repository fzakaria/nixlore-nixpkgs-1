From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/24] Plasma 6
Date: Mon, 05 Feb 2024 16:10:08 +0000
Message-ID: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Yes, the entire thing. I'm sorry in advance.

This is basically a copy of https://github.com/nix-community/kde2nix/, with minimal changes to keep things building.

Some words on the design:

- the meat of the packaging is actually the scripts in `maintainers/scripts/kde` that generate the package expressions and metadata
    - generating expressions saves a huge amount of work updating the package sets, and is based on the data used by upstream in CI, so it is known to generally be highly accurate
- `pkgs/kde` is kind of arbitrary, and so is `pkgs.kdePackages`, but it's definitely easier to keep everything in one scope for this, as there's a lot of cross-pollination
    - the package set is entirely self-contained for now, but third party applications will probably want to pull from it eventually
- it's a little weird to have Qt5 and Qt6 versions of things being built very differently, but the Qt5 stuff will go away in the next few months, so this is a temporary state
- the module is mostly based on the Plasma 5 one, but somewhat slimmed down
- the test is still running on X11, even though Wayland is the default upstream, because our tooling can't really do Wayland yet :(

Me and others have been running this as a daily driver during the betas/RCs, and it's been very stable so far.

The version included right now is 6.0-rc2, the final release is in a few weeks, and I hope to merge it then unless there are major objections.

Also, big thanks to everyone who tested and fixed things, including, but not limited to:
@jansol @mjm @raphaelr @rsniezek @SuperSandro2000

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
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/286522
base-commit: 796f010d617914b4831a69e4723a18e71f5a59c5
