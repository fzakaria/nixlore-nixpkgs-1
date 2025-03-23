From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nlopt: fix build, python3Packages.nlopt: init, nlopt: 2.7.1 -> 2.10.0
Date: Sun, 23 Mar 2025 22:46:10 +0000
Message-ID: <392544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392544
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

The `nlopt` package shifted from autoconf to CMake quite some time ago. The first commit updates the package to reflect this.
The second commit makes use of the Python bindings to add a suitable Python module.

The third commit updates nlopt to the latest version v2.10.0, adding support for building Java bindings on request, documentation by default, and disabling Luksan solvers to allow for an MIT-licensed release.
It adds three patches (two doc-related, one testing related) to ensure everything is output as expected, including fixing an off-by-one error in a CMakeLists.txt.

The last two commits reintroduce automatic updates and add support for separating debug info.

The final result is a new healthy package, and two more packages now building correctly, namely
`haskellPackages.hmatrix-nlopt` and `haskellPackages.nlopt-haskell`.

### Changelog:

https://github.com/stevengj/nlopt/releases/tag/v2.8.0
https://github.com/stevengj/nlopt/releases/tag/v2.9.0
https://github.com/stevengj/nlopt/releases/tag/v2.9.1
https://github.com/stevengj/nlopt/releases/tag/v2.10.0

### Checks done for v2.7.1

Successfully build and test nlopt
```console
$ nix-build -A nlopt
100% tests passed, 0 tests failed out of 57
```
Successfully build and test Python bindings
```console
$ nix-build -E "with import <nixpkgs> {}; (callPackage pkgs/development/libraries/nlopt/default.nix { withPython = true; })"
58/58 Test #58: test_python ......................   Passed    0.28 sec
100% tests passed, 0 tests failed out of 58
```
Successfully build and test Octave bindings
```console
$ nix-build -E "with import <nixpkgs> {}; (callPackage pkgs/development/libraries/nlopt/default.nix { withOctave = true; })"
58/58 Test #58: test_octave ......................   Passed    1.96 sec
100% tests passed, 0 tests failed out of 58
```
Successfully build and test both bindings at the same time
```console
$ nix-build -E "with import <nixpkgs> {}; (callPackage pkgs/development/libraries/nlopt/default.nix { withOctave = true; withPython = true; })"
58/59 Test #58: test_python ......................   Passed    0.44 sec
59/59 Test #59: test_octave ......................   Passed    0.47 sec
100% tests passed, 0 tests failed out of 59
```
### Checks done for v2.10.0:

Successfully build and test nlopt
```console
$ nix-build -A nlopt
100% tests passed, 0 tests failed out of 77
```
Successfully build and test Python bindings
```console
$ nix-build -E "with import <nixpkgs> {}; (callPackage pkgs/development/libraries/nlopt/default.nix { withPython = true; })"
78/82 Test #78: test_python24 ....................   Passed    0.50 sec
79/82 Test #81: test_python40 ....................   Passed    0.45 sec
80/82 Test #80: test_python31 ....................   Passed    0.51 sec
81/82 Test #79: test_python25 ....................   Passed    0.54 sec
82/82 Test #82: test_memoize .....................   Passed    0.99 sec
100% tests passed, 0 tests failed out of 82
```
Successfully build and test Octave bindings
```console
$ nix-build -E "with import <nixpkgs> {}; (callPackage pkgs/development/libraries/nlopt/default.nix { withOctave = true; })"
78/78 Test #78: test_octave ......................   Passed    0.55 sec
100% tests passed, 0 tests failed out of 78
```
Successfully build and test Java bindings
```console
$ nix-build -E "with import <nixpkgs> {}; (callPackage pkgs/development/libraries/nlopt/default.nix { withJava = true; })"
78/81 Test #81: test_java40 ......................   Passed    0.20 sec
79/81 Test #78: test_java24 ......................   Passed    0.24 sec
80/81 Test #79: test_java25 ......................   Passed    0.27 sec
81/81 Test #80: test_java31 ......................   Passed    0.27 sec
100% tests passed, 0 tests failed out of 81
```
Successfully build and test nlopt without Luksan solvers
```console
$ nix-build -E "with import <nixpkgs> {}; (callPackage pkgs/development/libraries/nlopt/default.nix { withoutLuksanSolvers = true; })"
100% tests passed, 0 tests failed out of 61

The following tests did not run:
         42 - testopt_algo11_obj0 (Disabled)
         43 - testopt_algo11_obj1 (Disabled)
         44 - testopt_algo12_obj0 (Disabled)
         45 - testopt_algo12_obj1 (Disabled)
         46 - testopt_algo13_obj0 (Disabled)
         47 - testopt_algo13_obj1 (Disabled)
         48 - testopt_algo14_obj0 (Disabled)
         49 - testopt_algo14_obj1 (Disabled)
         50 - testopt_algo15_obj0 (Disabled)
         51 - testopt_algo15_obj1 (Disabled)
         52 - testopt_algo16_obj0 (Disabled)
         53 - testopt_algo16_obj1 (Disabled)
         54 - testopt_algo17_obj0 (Disabled)
         55 - testopt_algo17_obj1 (Disabled)
         56 - testopt_algo18_obj0 (Disabled)
         57 - testopt_algo18_obj1 (Disabled)
```
Successfully build and test all bindings at the same time while disabling Luksan solvers
```console
$ nix-build -E "with import <nixpkgs> {}; (callPackage pkgs/development/libraries/nlopt/default.nix { withoutLuksanSolvers = true; withPython = true; withJava = true; withOctave = true; })"`

80/87 Test #85: test_java31 ......................   Passed    0.31 sec
81/87 Test #86: test_java40 ......................   Passed    0.19 sec
82/87 Test #78: test_python24 ....................   Passed    0.61 sec
83/87 Test #79: test_python25 ....................   Passed    0.62 sec
84/87 Test #81: test_python40 ....................   Passed    0.54 sec
85/87 Test #80: test_python31 ....................   Passed    0.62 sec
86/87 Test #87: test_octave ......................   Passed    0.55 sec
87/87 Test #82: test_memoize .....................   Passed    1.29 sec
100% tests passed, 0 tests failed out of 71

The following tests did not run:
         42 - testopt_algo11_obj0 (Disabled)
         43 - testopt_algo11_obj1 (Disabled)
         44 - testopt_algo12_obj0 (Disabled)
         45 - testopt_algo12_obj1 (Disabled)
         46 - testopt_algo13_obj0 (Disabled)
         47 - testopt_algo13_obj1 (Disabled)
         48 - testopt_algo14_obj0 (Disabled)
         49 - testopt_algo14_obj1 (Disabled)
         50 - testopt_algo15_obj0 (Disabled)
         51 - testopt_algo15_obj1 (Disabled)
         52 - testopt_algo16_obj0 (Disabled)
         53 - testopt_algo16_obj1 (Disabled)
         54 - testopt_algo17_obj0 (Disabled)
         55 - testopt_algo17_obj1 (Disabled)
         56 - testopt_algo18_obj0 (Disabled)
         57 - testopt_algo18_obj1 (Disabled)
```
### Checks done for both v2.7.1 and v2.10.0:

Skip checks
```console
$ nix-build -E "with import <nixpkgs> {}; (callPackage pkgs/development/libraries/nlopt/default.nix { }).overrideAttrs { doCheck = false; }"
```
Usage of dynamic and statically linked nlopt (continues) to function
```console
$ nixpkgs-review pr 392544
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/392544
base-commit: 11286c28a8ea9de0c3a9279ad3982656e65a89a4
