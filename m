From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python312Packages.sparse: cleanup & mark as broken on aarch64-linux
Date: Tue, 11 Feb 2025 07:05:58 +0000
Message-ID: <381086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381086
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- **python312Packages.sparse: add GaetanLepage as maintainer**
- **python312Packages.sparse: cleanup & mark as broken on aarch64-linux**

Fails in tests:
```
============================= test session starts ==============================
platform linux -- Python 3.12.8, pytest-7.4.4, pluggy-1.5.0
rootdir: /build/sparse-0.15.5
configfile: pytest.ini
testpaths: sparse
collected 5738 items

sparse/tests/test_array_function.py Fatal Python error: Segmentation fault

Current thread 0x0000fffff7ff5f20 (most recent call first):
  File "/build/sparse-0.15.5/sparse/_coo/indexing.py", line 171 in _mask
  File "/build/sparse-0.15.5/sparse/_coo/indexing.py", line 74 in getitem
  File "/build/sparse-0.15.5/sparse/_sparse_array.py", line 416 in reduce
  File "/build/sparse-0.15.5/sparse/_sparse_array.py", line 307 in _reduce
  File "/build/sparse-0.15.5/sparse/_sparse_array.py", line 342 in __array_ufunc__
  File "/build/sparse-0.15.5/sparse/_sparse_array.py", line 449 in sum
  File "/build/sparse-0.15.5/sparse/_sparse_array.py", line 705 in mean
  File "/build/sparse-0.15.5/sparse/_common.py", line 2122 in mean
  File "/build/sparse-0.15.5/sparse/_sparse_array.py", line 283 in __array_function__
  File "/build/sparse-0.15.5/sparse/tests/test_array_function.py", line 29 in test_unary
```
- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/381086
base-commit: a3d0825e2743c9d88128455db1ee5bacb81a4163
