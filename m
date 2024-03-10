From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] perlPackages.X11XCB: fix broken dependencies
Date: Sun, 10 Mar 2024 12:58:52 +0000
Message-ID: <294728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294728
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

`perlPackages.X11XCB` did not actually work, giving errors when trying to use the module:
1. `Can't locate XS/Object/Magic.pm in @INC ... at /nix/store/.../X11/XCB.pm line 18.`
   The problem is that `XSObjectMagic` was listed only in `buildInputs`, but it is actually a runtime dependency, so it should be listed in `propagatedBuildInputs` instead.  Although this error can be worked around by adding `XSObjectMagic` to the dependencies of the package which uses the module, it does not look like a proper way to fix the problem.
   Fix: Moved `XSObjectMagic` from `buildInputs` to `propagatedBuildInputs`.
2. `Can't load '/nix/store/.../X11/XCB/XCB.so' for module X11::XCB: /nix/store/.../X11/XCB/XCB.so: undefined symbol: xcb_randr_get_panning_reply ...`
   The problem is that `NIX_CFLAGS_LINK` did not contain `-lxcb-randr` (and also `-lxcb-xkb`, which then resulted in `undefined symbol: xcb_xkb_set_indicator_map`).
   Fix: Added `-lxcb-randr -lxcb-xkb` to `NIX_CFLAGS_LINK`.

The fixed module can now be used to run the `i3` test suite.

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
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
  (there are no executable binaries in this package, but the module works at least for running the `i3` tests)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Cc: @stigtsp

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/294728
base-commit: f0892debecef4ab4762b63518e1c6482a0c7db97
