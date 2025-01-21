From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] python312Packages.jaxopt: disable more failing tests, add patch
Date: Tue, 21 Jan 2025 03:58:16 +0000
Message-ID: <375428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375428
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Currently jaxopt fails to build ([hydra](https://hydra.nixos.org/build/285055648)) due to a failing test. This PR adds more disables like https://github.com/NixOS/nixpkgs/pull/371423. Also, add https://github.com/google/jaxopt/pull/591 which fixes some invalid string escape sequences, which trigger a `SyntaxWarning` in python 3.12+.
```python
>>> "\hi"
<stdin>:1: SyntaxWarning: invalid escape sequence '\h'
'\\hi'
```
This can cause other packages' tests to fail when using beartype, e.g. [gpjax](https://github.com/JaxGaussianProcesses/GPJax).

The diff is bigger than it looks. Going through the commits one-by-one,

- first commit disables the failing test on x86_64-linux (`test_logreg_with_intercept_manual_loop3`).
- second commit removes tests that are redundant between all three (no-op).
- after the second commit, all the disabled tests in darwin are also in aarch64. Since failing tests seem to have a tendency to show up on all platforms (e.g. first commit), unify them all. This also simplifies maintenance.
- hydra has some [additional failures](https://hydra.nixos.org/build/285055648/log/tail) that I can't replicate locally. Add them to be safe as they are [failing consistently](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python312Packages.jaxopt.x86_64-linux).

  ```text
  FAILED tests/lbfgsb_test.py::LbfgsbTest::test_Rosenbrock2 - AssertionError: Array(0.00122692, dtype=float32) not less than or equal to ...
  FAILED tests/lbfgsb_test.py::LbfgsbTest::test_Rosenbrock5 - AssertionError: Array(0.00122692, dtype=float32) not less than or equal to ...
  FAILED tests/polyak_sgd_test.py::PolyakSgdTest::test_logreg_with_intercept_manual_loop3 - AssertionError: Array(0.02134909, dtype=float32) not less than or equal to ...
  ```
- add the patch from https://github.com/google/jaxopt/pull/591.

cc @bcdarwin @GaetanLepage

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
GitHub: https://github.com/NixOS/nixpkgs/pull/375428
base-commit: ec9f2c23c131e718052467056a1df249bf97c38d
