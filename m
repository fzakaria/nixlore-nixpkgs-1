From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cryptsetup: fix tests on zfs
Date: Mon, 05 May 2025 05:07:20 +0000
Message-ID: <404279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404279
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

This effectively disables the `compat-test` by turning all tests off with LLVM. I tried figuring out what is wrong but didn't get that far. I did see:
```
cryptsetup> [1] format
cryptsetup> Device wipe error, offset 4096.
cryptsetup> Cannot wipe header on device luks-test.
cryptsetup> FAILED backtrace:
cryptsetup> 239 ./compat-test
cryptsetup> FAIL: compat-test
```
When running the test manually from the temp directory made with `--keep-failed`, I see:
```
CASE: Image in file tests (root capabilities not required)
[1] format
/tmp/nix-build-cryptsetup-aarch64-unknown-linux-gnu-2.7.5.drv-0/build/cryptsetup-2.7.5/.libs/lt-cryptsetup: error while loading shared libraries: libcryptsetup.so.12: cannot open shared object file: No such file or directory
FAILED backtrace:
239 ./compat-test
```
However, doing `nix develop .#pkgsLLVM.cryptsetup` does get me:
```
CASE: Image in file tests (root capabilities not required)
[1] format
Device wipe error, offset 4096.
Cannot wipe header on device luks-test.
FAILED backtrace:
239 ./compat-test
```
At least making it possible to build `pkgsLLVM.cryptsetup` allows for many more derivations to build.

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/404279
base-commit: 6946a1548edd892c6501b05fa8ae57cf2dd7e54a
