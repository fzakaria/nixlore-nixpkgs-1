From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] feishin: 0.5.1 -> 0.5.3, build from source
Date: Mon, 12 Feb 2024 05:08:09 +0000
Message-ID: <288210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288210
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This currently fails to run with
```
App threw an error during load
Error: Cannot find module 'mpris-service'
Require stack:
- /nix/store/scd452047r76hyp2506zmhvrlv5jgrha-feishin-0.5.3/opt/feishin/resources/app.asar/dist/main/main.js
- /nix/store/pdwgakam5llj22xi7d7vpxbldwgs9inc-electron-unwrapped-27.2.3/libexec/electron/resources/default_app.asar/main.js
- 
    at node:internal/modules/cjs/loader:1084:15
    at Function._resolveFilename (node:electron/js2c/browser_init:2:116646)
    at node:internal/modules/cjs/loader:929:27
    at Function._load (node:electron/js2c/asar_bundle:2:13327)
    at Module.require (node:internal/modules/cjs/loader:1150:19)
    at require (node:internal/modules/cjs/helpers:121:18)
    at 77178 (/nix/store/scd452047r76hyp2506zmhvrlv5jgrha-feishin-0.5.3/opt/feishin/resources/app.asar/dist/main/main.js:14:609796)
    at n (/nix/store/scd452047r76hyp2506zmhvrlv5jgrha-feishin-0.5.3/opt/feishin/resources/app.asar/dist/main/main.js:14:805763)
    at 91312 (/nix/store/scd452047r76hyp2506zmhvrlv5jgrha-feishin-0.5.3/opt/feishin/resources/app.asar/dist/main/main.js:14:543748)
    at n (/nix/store/scd452047r76hyp2506zmhvrlv5jgrha-feishin-0.5.3/opt/feishin/resources/app.asar/dist/main/main.js:14:805763)
```
because `mpris-service` is specified as a dependency in https://github.com/jeffvli/feishin/blob/v0.5.3/release/app/package.json.
It would be nice if someone who actually uses the package could pick up the work.

## Description of changes
Diff: https://github.com/jeffvli/feishin/compare/refs/tags/v0.5.1...v0.5.3

Changelog: https://github.com/jeffvli/feishin/releases/tag/v0.5.3

fixes https://github.com/NixOS/nixpkgs/issues/287765
cc @nadir-ishiguro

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
GitHub: https://github.com/NixOS/nixpkgs/pull/288210
base-commit: 4477ea4df78489cd91195df19a324ba46a84ab89
