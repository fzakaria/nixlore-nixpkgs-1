From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] sgx-sdk: 2.21 -> 2.23
Date: Wed, 24 Jan 2024 06:07:54 +0000
Message-ID: <283405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283405
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Updates the sgx-* package family to the latest 2.23 release. These packages are used (1) by devs to build Intel SGX enclaves and (2) by operators running the NixOS `aesmd` service to easily run enclaves on servers. Intel SGX is a Confidential Computing technology for running enclaves and confidential VMs (Intel TDX) on Intel server CPUs alongside an untrusted hypervisor/Linux/userspace software stack.

These changes were tested on an Azure gen2 VM (DCSv3) running NixOS.

- sgx-sdk/ipp-crypto: 2021.9.0 -> 2021.10.0
  - gcc 13 still failing to compile w/o warnings...
  - Diff: <https://github.com/intel/ipp-crypto/compare/ippcp_2021.9.0...ippcp_2021.10.0>
  - Changelog: <https://github.com/intel/ipp-crypto/blob/ippcp_2021.10.0/CHANGELOG.md>
- sgx-sdk: 2.21 -> 2.23
  - `make preparation` step keeps changing; use a more maintainable .patch
    approach instead of copying over steps from Makefile.
  - Remove stale patch.
  - Add build reproducibility patch for binary-bundled zip files, courtesy of @haraldh <3
  - Diff: <https://github.com/intel/linux-sgx/compare/sgx_2.21...sgx_2.23>
  - Changelog (2.22): <https://github.com/intel/linux-sgx/releases/tag/sgx_2.22>
  - Changelog (2.23): <https://github.com/intel/linux-sgx/releases/tag/sgx_2.23>
- sgx-psw: 2.21 -> 2.23
- sgx-azure-dcap-client: 1.12.1 -> 1.12.3
  - Diff: <https://github.com/microsoft/Azure-DCAP-Client/compare/1.12.1...1.12.3>
- sgx-ssl: 1.1.1u -> 3.0.12
  - Extract tests into separate build-only derivation, since SIM mode tests don't work on non-Intel hardware.
  - Diff: <https://github.com/intel/intel-sgx-ssl/compare/lin_2.21_1.1.1u...3.0_Rev2>
- sgx-sdk: add 'phlip9' as maintainer of sgx packages

For additional context, see also my previous update PR (2.16 -> 2.21): <https://github.com/NixOS/nixpkgs/pull/254845>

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/283405
base-commit: f945939fd679284d736112d3d5410eb867f3b31c
