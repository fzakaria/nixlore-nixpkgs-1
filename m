From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lemurs: 0.3.2 -> 0.3.2-unstable-2024-07-24; add maintainer; cleanup `with lib;`
Date: Fri, 21 Feb 2025 21:41:13 +0000
Message-ID: <384051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384051
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated Lemurs to it's latest git revision, as the current version includes hardcoded paths to binaries, making it very difficult to get working correctly under nix. These changes include configuration options to use user-defined paths, e.g. `/run/current-system/sw/bin/xorg` for a hypothetical NixOS configuration.

Full Changes:
https://github.com/coastalwhite/lemurs/compare/v0.3.2...main

More info on Lemurs NixOS support:
https://github.com/coastalwhite/lemurs/issues/206
https://discourse.nixos.org/t/lemurs-dm-doesnt-work/45300/4?u=nullcube
#329496

Added `bash` and `systemdMinimal` to the `buildInputs` for Lemurs, bash is basically a [required dependency](https://github.com/coastalwhite/lemurs/blob/1d4be7d0c3f528a0c1e9326ac77f1e8a17161c83/extra/config.toml#L61-L62), and systemdMinimal is for the [power controls](https://github.com/coastalwhite/lemurs/blob/1d4be7d0c3f528a0c1e9326ac77f1e8a17161c83/extra/config.toml#L121-L147) by default. These changes aren't strictly necessary so if I'm misremembering how `buildInputs` works, or if anybody objects, I can remove them.

Added myself as a maintainer for Lemurs.

Removed `meta = with lib;`, tracking #208242

Tagging
@coastalwhite, @Stunkymonkey, @JeremiahSecrist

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
GitHub: https://github.com/NixOS/nixpkgs/pull/384051
base-commit: 3eb000d6aed9aab6ff392ab4aa57648f79661699
