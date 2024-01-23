From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stratisd: fix build due to unused imports
Date: Tue, 23 Jan 2024 22:07:02 +0000
Message-ID: <283324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283324
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `rustc` 1.75, many rust project that use `#[deny(warnings)]` stopped building due to unused imports that didn't trigger build failures before for some reason.

`stratisd` now also fails to build because of a couple of those, but they have already been fixed upstream.  This PR pulls in the respective two upstream commits via `fetchpatch` until the next version gets released.

Failing Hydra build: https://hydra.nixos.org/build/245589489
Hydra log: https://hydra.nixos.org/build/245589489/nixlog/8

Relevant log excerpt:
```
error: unused imports: `StratSectorSizes`, `initialize_devices`
  --> src/engine/strat_engine/backstore/mod.rs:19:31
   |
19 |     blockdev::{StratBlockDev, StratSectorSizes, UnderlyingDevice},
   |                               ^^^^^^^^^^^^^^^^
...
24 |     devices::{find_stratis_devs_by_uuid, initialize_devices, ProcessedPathInfos, UnownedDevices},
   |                                          ^^^^^^^^^^^^^^^^^^
   |
   = note: `-D unused-imports` implied by `-D unused`
   = help: to override `-D unused` add `#[allow(unused_imports)]`

error: unused imports: `DeviceInfo`, `LInfo`
  --> src/engine/strat_engine/liminal/mod.rs:12:30
   |
12 |     device_info::{DeviceSet, LInfo},
   |                              ^^^^^
13 |     identify::{find_all, DeviceInfo},
   |                          ^^^^^^^^^^

error: unused import: `StaticHeaderSize`
 --> src/engine/strat_engine/metadata/sizes.rs:9:26
  |
9 |     static_header_size::{StaticHeaderSize, STATIC_HEADER_SIZE},
  |                          ^^^^^^^^^^^^^^^^

error: unused import: `ThinPoolState`
  --> src/engine/strat_engine/thinpool/mod.rs:15:46
   |
15 |     thinpool::{ThinPool, ThinPoolSizeParams, ThinPoolState, DATA_BLOCK_SIZE},
   |                                              ^^^^^^^^^^^^^

error: unused import: `Engine`
  --> src/engine/types/mod.rs:22:14
   |
22 |     engine::{Engine, StateDiff},
   |              ^^^^^^

error: could not compile `stratisd` (lib) due to 5 previous errors
make: *** [Makefile:200: build] Error 101
```
## Description of changes

Apply two upstream commits that clean up unused imports.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/283324
base-commit: cd2b5c1cc2b48a900421db55ee7d71f8bbf76bf6
