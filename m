From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python312Packages.pylance: skip failing tests on darwin
Date: Sat, 14 Sep 2024 15:52:08 +0000
Message-ID: <341866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341866
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Currently failing (on `darwin`) with:
```
=========================== short test summary info ============================
FAILED test_vector_index.py::test_index_with_no_centroid_movement - AttributeError: module 'torch.distributed' has no attribute 'is_initialized'
FAILED test_vector_index.py::test_index_cast_centroids - AttributeError: module 'torch.distributed' has no attribute 'is_initialized'
FAILED torch_tests/test_bench_utils.py::test_ground_truth - AttributeError: module 'torch.distributed' has no attribute 'is_initialized'
FAILED torch_tests/test_data.py::test_iter_over_dataset_fixed_shape_tensor - AttributeError: module 'torch.distributed' has no attribute 'is_initialized'
FAILED torch_tests/test_data.py::test_iter_over_dataset_fixed_size_lists - AttributeError: module 'torch.distributed' has no attribute 'is_initialized'
FAILED torch_tests/test_data.py::test_iter_filter - AttributeError: module 'torch.distributed' has no attribute 'is_initialized'
FAILED torch_tests/test_data.py::test_convert_int_tensors[uint8] - AttributeError: module 'torch.distributed' has no attribute 'is_initialized'
FAILED torch_tests/test_data.py::test_convert_int_tensors[int64] - AttributeError: module 'torch.distributed' has no attribute 'is_initialized'
======= 8 failed, 263 passed, 27 skipped, 5 warnings in 95.11s (0:01:35) =======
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
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/341866
base-commit: acdc6d79cf3c67fc22bf664b307e46ea25ffbe44
