From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests: disable logrotate service by default in tests
Date: Thu, 16 Nov 2023 12:10:48 +0000
Message-ID: <267880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267880
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
Disable logrotate service by default in tests.
When using a hardened profile, it is impossible to run tests.
An error occurs when running any test:
```
/nix/store/vwkvhj69z4qqgmpa2lwm97kabf12p26r-coreutils-9.3/bin/id: cannot find name for group ID 30000
error: builder for '/nix/store/6wmqvxlccxnlbdj5arm91qgpqsislhz4-logrotate.conf.drv' failed with exit code 1;
       last 1 log lines:
       > /nix/store/vwkvhj69z4qqgmpa2lwm97kabf12p26r-coreutils-9.3/bin/id: cannot find name for group ID 30000
       For full logs, run 'nix log /nix/store/6wmqvxlccxnlbdj5arm91qgpqsislhz4-logrotate.conf.drv'.
error: 1 dependencies of derivation '/nix/store/yidgsg5apxqkrh8m6ysczxkjssqqdfmx-unit-logrotate-checkconf.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z3ba1iv8ykmg5m7f2c8jn1bx33hh9vmq-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nqx0g8lbvjl1ssilhbb72jmxsnhjr73b-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ga811bzfl4ll6wqa5ny043az2w6cxdzn-nixos-system-defaultMachine-23.11.git.d0c6e21c31da.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gy69yj9nnr01yn70s88sl91c3p77q1qx-nixos-vm.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7x3xcrp9svqiy2f00sk4fz3xgx6n7j3c-nixos-test-driver-logrotate.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1fp3i86ww4691cc38jyz5gi2g36yxcbl-vm-test-run-logrotate.drv' failed to build

```

In addition, there is no need to run logrotate in all tests.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/267880
base-commit: f5f3b69dc28d577c61079e2c4c37eea331f6f94b
