From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] scx: 1.0.5 -> 1.0.6; build all rust subpackages together
Date: Fri, 22 Nov 2024 14:31:30 +0000
Message-ID: <358154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358154
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/sched-ext/scx/compare/v1.0.5...v1.0.6

### Why the rewrite?

Previous implementation had Cargo.locks all over the place, against the wishes of https://github.com/NixOS/nixpkgs/issues/327063

Now we can just build the rust subpackages from the workspace. Moreover, previous implementation was incompatible with v1.0.6, Rust binaries segfaulted (https://github.com/sched-ext/scx/issues/927)

### NOTE to users:

`scx_rustland` seems to have been affected by a kernel regression (https://github.com/sched-ext/scx/issues/788), please choose another scheduler if you are affected.

This PR removes subpackages like `scx.rustland`, `scx.lavd`, ... If you were using any of these packages, just change it to `scx.rustscheds`, it contains all rust based schedulers. `scx.full` is the same, will work as expected.

### NOTE to maintainers:

In future, when updating this package, run the `update.sh`, it will get the latest release version of scx, as well as get the compatible bpftool and libbpf revisions.

~Make sure to update the `cargoHash` of `scx.rustscheds`, by building the package and getting the correct hash from the build failure. I couldn't figure out how to implement auto updating this in the script.~
Update script should now also update cargoHash properly, if it does not please do it manually.

Closes https://github.com/NixOS/nixpkgs/pull/357571

###

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/358154
base-commit: 49035161b9ab89b78395e1733cfc5aa2b4c0b78e
