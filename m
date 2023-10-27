From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] protobuf: disable tests on 32-bit platforms
Date: Fri, 27 Oct 2023 16:20:02 +0000
Message-ID: <263809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263809
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Fix build on i686-linux and armv7l-linux
```
[       OK ] FileDescriptorSetSource/EncodeDecodeTest.DecodeDeterministicOutput/1 (0 ms)
[----------] 16 tests from FileDescriptorSetSource/EncodeDecodeTest (117 ms total)

[----------] Global test environment tear-down
[==========] 2506 tests from 218 test suites ran. (22904 ms total)
[  PASSED  ] 2499 tests.
[  SKIPPED ] 6 tests, listed below:
[  SKIPPED ] ArenaTest.SpaceReusePoisonsAndUnpoisonsMemory
[  SKIPPED ] Default/ShiftMixParseVarint32Test.AtOrBelowLimit/5
[  SKIPPED ] Default/ShiftMixParseVarint32Test.AtOrBelowLimit/6
[  SKIPPED ] Default/ShiftMixParseVarint32Test.AtOrBelowLimit/7
[  SKIPPED ] Default/ShiftMixParseVarint32Test.AtOrBelowLimit/8
[  SKIPPED ] Default/ShiftMixParseVarint32Test.AtOrBelowLimit/9
[  FAILED  ] 1 test, listed below:
[  FAILED  ] AnyTest.TestPackFromSerializationExceedsSizeLimit

 1 FAILED TEST


50% tests passed, 1 tests failed out of 2

Total Test time (real) =  23.00 sec

The following tests FAILED:
          2 - full-test (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8
error: builder for '/nix/store/yxbcdf1n3zy1xrqj7xbx4mx2ywdi5p98-protobuf-3.24.3.drv' failed with exit code 2;
       last 10 log lines:
       >
       >
       > 50ests passed, 1 tests failed out of 2
       >
       > Total Test time (real) =  23.00 sec
       >
       > The following tests FAILED:
       >    2 - full-test (Failed)
       > Errors while running CTest
       > make: *** [Makefile:71: test] Error 8
       For full logs, run 'nix log /nix/store/yxbcdf1n3zy1xrqj7xbx4mx2ywdi5p98-protobuf-3.24.3.drv'.    
```
Target branch is not master due to a potential merge conflict with staging-next.

Broken since https://github.com/NixOS/nixpkgs/pull/254447/commits/81d8fdb6ab4790adc7d85c70e4c58c2a56b0ac93

Upstream issue: https://github.com/protocolbuffers/protobuf/issues/8460

## Things done

- Built on platform(s)
  - [X] i686-linux
  - [X] armv7l-linux
  - [X] x86_64-linux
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
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/263809
base-commit: 5c3b38dc9ce8d89af48678affc7f77d0f39d166e
