From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] lib.systems: deprecate `==` comparison between elaborated platforms
Date: Fri, 07 Feb 2025 06:04:22 +0000
Message-ID: <380005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380005
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As suggested by @wolfgangwalther https://github.com/NixOS/nixpkgs/pull/380005#discussion_r1947114008, I've scaled back this PR to focus on the treewide deprecation of `==` comparison between elaborated platform attrsets. The other changes are replaced by #380342.

This is in contrast to the previous effort to fully support `==` with elaborated platform attrsets: #238331. Also related: #278001.

A "backwards compatibility" item has been added to the release notes.

Added `equals` and `notEquals` functions to elaborated systems. This makes replacing `==` and `!=` usage simpler, and also provides a convenient alternative to using `lib.systems.equals` directly.

Added an extra attr (`warnAboutEquality`) to elaborated systems that exists only to produce a warning when evaluated. This is intended to detect `==` comparison being used with platform attrsets, suggested by @roberth https://github.com/NixOS/nixpkgs/pull/380005#discussion_r1946245110.

This approach isn't perfect, because it is only evaluated if the `==` comparison has not already short-circuited. E.g. if the attr-count is different or some other difference has already been found before getting to the `warnAboutEquality` attr. These limitations were raised by @wolfgangwalther https://github.com/NixOS/nixpkgs/pull/380005#discussion_r1947132275 and were also discussed in [this note](https://github.com/NixOS/nixpkgs/pull/238331#issuecomment-1600066095).

The treewide change has been done using some regex search/replace together with vim's quickfix list and some manual checking. It covers ~600 changes, so I haven't been able to check each individual replacement in detail. As mentioned by @roberth, many of the replacements could probably use `canExec` instead of `equals`, but that change is not in scope for this PR.

Old summary

Intended to enable composition of package sets by preserving the original un-elaborated arguments passed to `lib.systems.elaborate`.

This PR does not actually make package sets composable, but it is intended that the implementation proposed here will enable @wolfgangwalther to revisit their earlier work in #303849 and #376988 without needing to make changes to the public API or the `nixpkgs` nixos module.

Adds:
- `lib.systems.isElaborated`
- A `_type` tag for elaborated systems
- `input` attr on elaborated systems
- `lib.systems.equals` ignores the new `input` attr

Additionally:
- added `equals` and `notEquals` "method" attr-functions for convenience, and to allow comparison without needing access to `lib`
- treewide migration from `==` -> `<platform>.equals`
- elaborated platforms now warn when fully evaluated, in order to warn against using `==`

cc @wolfgangwalther @roberth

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
  - [x] `nix-build ./lib/tests/release.nix --abort-on-warn --show-trace`
  - [ ] [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - [ ] and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - [ ] or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - [ ] made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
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
GitHub: https://github.com/NixOS/nixpkgs/pull/380005
base-commit: a50c627772f0f6dc63eddb989a1ab50ea9f49906
