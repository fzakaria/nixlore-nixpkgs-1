From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] onnxruntime: 1.15.1 -> 1.16.3
Date: Fri, 02 Feb 2024 15:22:22 +0000
Message-ID: <285821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285821
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an attempt at fixing and updating `onnxruntime`. Unfortunately, some tests are failing:
```
onnxruntime> [----------] Global test environment tear-down
onnxruntime> [==========] 3790 tests from 269 test suites ran. (67205 ms total)
onnxruntime> [  PASSED  ] 3780 tests.
onnxruntime> [  FAILED  ] 10 tests, listed below:
onnxruntime> [  FAILED  ] TransposeOpTest.PermRankDoesNotMatchTensorRank
onnxruntime> [  FAILED  ] TfIdfVectorizerTest.Int32_TF_onlyBigrams_Skip0_Empty_Dim1Fail
onnxruntime> [  FAILED  ] TfIdfVectorizerTest.Int32_TF_onlyBigrams_Skip0_Empty_Dim2
onnxruntime> [  FAILED  ] TfIdfVectorizerTest.Int32_TF_onlyBigrams_Skip01_Empty_Dim2
onnxruntime> [  FAILED  ] ConvTest.Conv1D_Invalid_Input_Shape
onnxruntime> [  FAILED  ] ConvTest.Conv2D_Invalid_Input_Shape
onnxruntime> [  FAILED  ] InferenceSessionTests.TestStrictShapeInference
onnxruntime> [  FAILED  ] FunctionTest.AttrSaturateNan
onnxruntime> [  FAILED  ] GraphTransformationTests.GatherToSplitFusion
onnxruntime> [  FAILED  ] GraphTransformationTests.GatherToSplitFusion_NoSqueeze
```
I don't know if this is due to the fact that we use an outdated version of `googletest` compared to what they have upstream...

Changelog: https://github.com/microsoft/onnxruntime/releases/tag/v1.16.3

cc @jonringer  @puffnfresh @ck3d @cbourjau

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
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/285821
base-commit: 9fb0002f91eaf8dcbb66110b55c7aead7086f7bb
