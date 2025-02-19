From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.pytest-doctestplus: 1.3.0 -> 1.4.0
Date: Wed, 19 Feb 2025 10:11:58 +0000
Message-ID: <383320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383320
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves build error:

`nix-build -A python311Packages.pytest-doctestplus`
```
       > plugins: doctestplus-1.3.0
       > collected 1 item / 1 error
       >
       > ==================================== ERRORS ====================================
       > ________ ERROR collecting build/lib.linux-x86_64-cpython-311/module2.py ________
       > /build/source/pytest_doctestplus/plugin.py:302: in collect
       >     for test in finder.find(module):
       > /build/source/pytest_doctestplus/plugin.py:851: in find
       >     tests += doctest.DocTestFinder.find(
       > /nix/store/gzl581vkwymk2iys5zz6k1k1zdf03ba1-python3-3.11.11/lib/python3.11/doctest.py:942: in find
       >     self._find(tests, obj, name, module, source_lines, globs, {})
       > /nix/store/gzl581vkwymk2iys5zz6k1k1zdf03ba1-python3-3.11.11/lib/python3.11/doctest.py:1004: in _find
       >     test = self._get_test(obj, name, module, globs, source_lines)
       > /nix/store/gzl581vkwymk2iys5zz6k1k1zdf03ba1-python3-3.11.11/lib/python3.11/doctest.py:1072: in _get_test
       >     lineno = self._find_lineno(obj, source_lines)
       > /nix/store/gzl581vkwymk2iys5zz6k1k1zdf03ba1-python3-3.11.11/lib/python3.11/doctest.py:1121: in _find_lineno
       >     obj = inspect.unwrap(obj).__code__
       > E   AttributeError: 'numpy.ufunc' object has no attribute '__code__'
       > =========================== short test summary info ============================
       > ERROR build/lib.linux-x86_64-cpython-311/module2.py - AttributeError: 'numpy....
       > !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
       > =============================== 1 error in 0.23s ===============================
       > =========================== short test summary info ============================
       > FAILED tests/test_doctestplus.py::test_ufunc - AssertionError: ([], [], [<CollectReport 'build/lib.linux-x86_64-cpython-31...
       > ============ 1 failed, 44 passed, 6 deselected, 1 xfailed in 6.35s =============
```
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
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/383320
base-commit: d254fd973c0ce7c7c8ae2a4251d9d801368508e3
