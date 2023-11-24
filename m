From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] {db48,libffi,pam,sharutils}: fix `pkgsLLVM` builds
Date: Fri, 24 Nov 2023 22:24:51 +0000
Message-ID: <269729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269729
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TODO check for upstream patches

These fail with

`ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]`

To test, add a `lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform)` so there will be less rebuilds

`libffi` tests disabled on canExecute cross because
```
UNRESOLVED: libffi.bhaible/test-call.c -W -Wall -DDGTEST=1 -Wno-unused-variable -Wno-unused-parameter -Wno-uninitialized -O0 compilation failed to produce executable
Executing on host: x86_64-unknown-linux-musl-clang  ../../testsuite/libffi.bhaible/test-call.c   -W -Wall -DDGTEST=1 -Wno-unused-variable -Wno-unused-parameter -Wno-uninitialized -O2  -I/build/libffi-3.4.4/x86_64-unknown-linux-musl/testsuite/../include -I../../testsuite/../include  -I/build/libffi-3.4.4/x86_64-unknown-linux-musl/testsuite/../include/.. -L/build/libffi-3.4.4/x86_64-unknown-linux-musl/testsuite/../.libs  -lffi -lm  -o ./test-call.exe    (timeout = 300)
spawn -ignore SIGHUP x86_64-unknown-linux-musl-clang ../../testsuite/libffi.bhaible/test-call.c -W -Wall -DDGTEST=1 -Wno-unused-variable -Wno-unused-parameter -Wno-uninitialized -O2 -I/build/libffi-3.4.4/x86_64-unknown-linux-musl/testsuite/../include -I../../testsuite/../include-I/build/libffi-3.4.4/x86_64-unknown-linux-musl/testsuite/../include/.. -L/build/libffi-3.4.4/x86_64-unknown-linux-musl/testsuite/../.libs -lffi -lm -o ./test-call.exe
/nix/store/clang-16.0.6/bin/clang: Relink `/nix/store/libunwind-x86_64-unknown-linux-musl-16.0.6/lib/libunwind.so.1' with `/nix/store/glibc-2.38-27/lib/libc.so.6' for IFUNC symbol `memset'
/nix/store/musl-clang-wrapper-16.0.6/bin/x86_64-unknown-linux-musl-clang: line 261:  4349 Segmentation fault      (core dumped) /nix/store/clang-16.0.6/bin/clang "@$responseFile"
compiler exited with status 1
FAIL: libffi.bhaible/test-call.c -W -Wall -DDGTEST=1 -Wno-unused-variable -Wno-unused-parameter -Wno-uninitialized -O2 (test for excess errors)
Excess errors:
/nix/store/clang-16.0.6/bin/clang: Relink `/nix/storelibunwind-x86_64-unknown-linux-musl-16.0.6/lib/libunwind.so.1' with `/nix/store/glibc-2.38-27/lib/libc.so.6' for IFUNC symbol `memset'
/nix/store/x86_64-unknown-linux-musl-clang-wrapper-16.0.6/bin/x86_64-unknown-linux-musl-clang: line 261:  4349 Segmentation fault      (core dumped) /nix/store/clang-16.0.6/bin/clang "@$responseFile"
```
## Description of changes

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

### Priorities

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/269729
base-commit: d6485348fdd7f93546e2ce002b2fe82cc4cb4b7b
