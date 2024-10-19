From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] electrum: fix build, update to 4.5.6
Date: Sat, 19 Oct 2024 11:50:00 +0000
Message-ID: <349753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349753
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*   Since the [update to version 5](https://github.com/NixOS/nixpkgs/pull/338885), the `python3Packages.protobuf` package no longer provides the `protoc` program, causing the [`electrum` build to fail](https://hydra.nixos.org/build/275626673/nixlog/1).  Instead, one has to add `pkgs.protobuf` (not the python package) directly.
*   Update `electrum` to newest version 4.5.6.  Notable changes (documented in the [release notes](https://github.com/spesmilo/electrum/blob/4.5.6/RELEASE-NOTES)) include:
    *   [Tests are now packaged in the release tarball](https://github.com/spesmilo/electrum/blob/4.5.6/RELEASE-NOTES#L31).  Due to this we can drop our mechanism to inject the tests during the build process.  This is even necessary as the build would now fail with this mechanism still active (therefore the update commit also drops the test injection mechanism).
    *   The version requirement for `ledger-bitcoin` [got bumped to "<0.4"](https://github.com/spesmilo/electrum/blob/4.5.6/RELEASE-NOTES#L24).  This allows us to unpin the version.
*   Switch to new [build-system/dependencies](https://github.com/NixOS/nixpkgs/pull/271597)

This should fix https://github.com/NixOS/nixpkgs/issues/349746

Notifying maintainers: @joachifm @np @prusnak @chewblacka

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
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

## Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- electrum
- electrum.dist

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/349753
base-commit: 99e0ded43893c67755a0fabcf87b1c232d05108c
