From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/quorum: fix geth args, fix test
Date: Wed, 11 Sep 2024 10:51:38 +0000
Message-ID: <341181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341181
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/quorum: update geth flags

- upstream commit changing `ws` args:
https://github.com/Consensys/quorum/commit/c989bca173681f4462985cec2d30616aa0774edd
- upstream commit changing `minerthreads` arg:
https://github.com/Consensys/quorum/commit/f0998415ba9a73f0add32f9b5aed2aec98b9a7f3

nixos/tests/quorum: fix test

- add `services.quorum.genesis.config.homesteadBlock = 1`. Without it test fails with error:
```text
quorum-pre-start[822]: Fatal: Failed to write genesis block: unsupported fork ordering: homesteadBlock not enabled, but eip150Block enabled at 1
```
## Description of changes

Fixes `nixosTests.quorum` (fails since `2023-09-30`):
https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.quorum.x86_64-linux
https://hydra.nixos.org/build/272043647
Error log:
```text
machine # [   34.242043] quorum-pre-start[848]: Fatal: Failed to write genesis block: unsupported fork ordering: homesteadBlock not enabled, but eip150Block enabled at 1
machine # [   34.261231] systemd[1]: quorum.service: Control process exited, code=exited, status=1/FAILURE
machine # [   34.263964] systemd[1]: quorum.service: Failed with result 'exit-code'.
machine # [   34.271125] systemd[1]: Failed to start Quorum daemon.
machine # [   34.274217] systemd[1]: quorum.service: Consumed 1.430s CPU time, 26.3M memory peak.
machine # Job for quorum.service failed because the control process exited with error code.
```
with `homesteadBlock` added to test config `geth` errors on incorrect args:
```text
vm-test-run-quorum> machine # [   16.256542] geth[838]: Incorrect Usage. flag provided but not defined: -minerthreads
vm-test-run-quorum> machine # [   49.213644] geth[1026]: Incorrect Usage. flag provided but not defined: -wsaddr
```
`nixos/quourum` module commit fixes it, updating args to new ones.

Listed test maintainer:
@mmahut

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
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/341181
base-commit: f0b257363c7cd24b78d5212207126af9c5d755e3
