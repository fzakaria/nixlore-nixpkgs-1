From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] {_cuda.extensions,pkgsCuda,pkgsForCudaArch}: init
Date: Mon, 12 May 2025 21:06:09 +0000
Message-ID: <406568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406568
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR:

- Includes CUDA language section documentation fixups and new sections (including a CUDA User Guide!)
- Introduces and documents `_cuda.extensions`, `pkgsCuda`, and `pkgsForCudaArch`
- Fixes package set leakage in versioned, non-default instances of the CUDA package set (e.g., `cudaPackages_11_8`, `cudaPackages_12_2`, etc.) and documents `cudaPackages.pkgs`

> [!NOTE]
>
> There is a increase to evaluation time for attributes which draw from the non-default CUDA package set due to the implementation of the fix for package set leakage.

As an example, consider `catboost`, which requires `cudaPackages_11`, and saw a slight slowdown from about `0.49` seconds to about `0.55` seconds:

Before
```json
{
  "cpuTime": 0.4951170086860657,
  "envs": {
    "bytes": 14589216,
    "elements": 1034109,
    "number": 789543
  },
  "gc": {
    "cycles": 1,
    "heapSize": 402915328,
    "totalBytes": 182882816
  },
  "list": {
    "bytes": 1729208,
    "concats": 22189,
    "elements": 216151
  },
  "nrAvoided": 846465,
  "nrExprs": 217900,
  "nrFunctionCalls": 711585,
  "nrLookups": 381381,
  "nrOpUpdateValuesCopied": 4538315,
  "nrOpUpdates": 45631,
  "nrPrimOpCalls": 417981,
  "nrThunks": 908748,
  "sets": {
    "bytes": 89235808,
    "elements": 5467638,
    "number": 109600
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 16,
    "Env": 8,
    "Value": 24
  },
  "symbols": {
    "bytes": 464088,
    "number": 44826
  },
  "time": {
    "cpu": 0.4951170086860657,
    "gc": 0.002,
    "gcFraction": 0.004039449190621771
  },
  "values": {
    "bytes": 52030200,
    "number": 2167925
  }
}
```
After
```json
{
  "cpuTime": 0.5533679723739624,
  "envs": {
    "bytes": 22146784,
    "elements": 1569057,
    "number": 1199291
  },
  "gc": {
    "cycles": 1,
    "heapSize": 402915328,
    "totalBytes": 275970768
  },
  "list": {
    "bytes": 2658768,
    "concats": 31839,
    "elements": 332346
  },
  "nrAvoided": 1285255,
  "nrExprs": 217978,
  "nrFunctionCalls": 1073751,
  "nrLookups": 590551,
  "nrOpUpdateValuesCopied": 6945741,
  "nrOpUpdates": 65022,
  "nrPrimOpCalls": 644075,
  "nrThunks": 1375075,
  "sets": {
    "bytes": 135716224,
    "elements": 8314615,
    "number": 167649
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 16,
    "Env": 8,
    "Value": 24
  },
  "symbols": {
    "bytes": 464266,
    "number": 44837
  },
  "time": {
    "cpu": 0.5533679723739624,
    "gc": 0.002,
    "gcFraction": 0.003614231577985893
  },
  "values": {
    "bytes": 77944752,
    "number": 3247698
  }
}
```
The largest measured increase in evaluation time comes from `pkgs/top-level/release-cuda.nix`, which instantiates *every* CUDA package set, jumping from about `7.7` seconds to about `25.6` seconds:

Before
```json
{
  "cpuTime": 7.651072025299072,
  "envs": {
    "bytes": 438816984,
    "elements": 31661704,
    "number": 23190419
  },
  "gc": {
    "cycles": 9,
    "heapSize": 1829953536,
    "totalBytes": 3203691584
  },
  "list": {
    "bytes": 60658712,
    "concats": 1043070,
    "elements": 7582339
  },
  "nrAvoided": 24049709,
  "nrExprs": 1224124,
  "nrFunctionCalls": 20635918,
  "nrLookups": 10945781,
  "nrOpUpdateValuesCopied": 47363986,
  "nrOpUpdates": 1770862,
  "nrPrimOpCalls": 9565514,
  "nrThunks": 27756355,
  "sets": {
    "bytes": 1151189808,
    "elements": 67027422,
    "number": 4921941
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 16,
    "Env": 8,
    "Value": 24
  },
  "symbols": {
    "bytes": 937835,
    "number": 81382
  },
  "time": {
    "cpu": 7.651072025299072,
    "gc": 2.613,
    "gcFraction": 0.34152076877068227
  },
  "values": {
    "bytes": 977363952,
    "number": 40723498
  }
}
```
After
```json
{
  "cpuTime": 25.631572723388672,
  "envs": {
    "bytes": 1542351136,
    "elements": 110687785,
    "number": 82106107
  },
  "gc": {
    "cycles": 13,
    "heapSize": 7483875328,
    "totalBytes": 12488948416
  },
  "list": {
    "bytes": 194446808,
    "concats": 3671610,
    "elements": 24305851
  },
  "nrAvoided": 87539852,
  "nrExprs": 1224245,
  "nrFunctionCalls": 75285426,
  "nrLookups": 35311482,
  "nrOpUpdateValuesCopied": 236831655,
  "nrOpUpdates": 6330797,
  "nrPrimOpCalls": 35780617,
  "nrThunks": 94455780,
  "sets": {
    "bytes": 4987623664,
    "elements": 298972000,
    "number": 12754479
  },
  "sizes": {
    "Attr": 16,
    "Bindings": 16,
    "Env": 8,
    "Value": 24
  },
  "symbols": {
    "bytes": 937946,
    "number": 81387
  },
  "time": {
    "cpu": 25.631572723388672,
    "gc": 7.534,
    "gcFraction": 0.2939343629556241
  },
  "values": {
    "bytes": 3475471944,
    "number": 144811331
  }
}
```
Given the small number of packages which use a non-default version of the CUDA package set:

- `catboost`: https://github.com/NixOS/nixpkgs/blob/846783c12b7a8da2fc4f0636bb1025bc03a71730/pkgs/top-level/all-packages.nix#L7802
- `dcgm`: https://github.com/NixOS/nixpkgs/blob/846783c12b7a8da2fc4f0636bb1025bc03a71730/pkgs/by-name/dc/dcgm/package.nix#L9-L10
- Old releases of `magma`: https://github.com/NixOS/nixpkgs/blob/846783c12b7a8da2fc4f0636bb1025bc03a71730/pkgs/development/libraries/science/math/magma/generic.nix#L45-L46
- `python3Packages.paddlepaddle`: https://github.com/NixOS/nixpkgs/blob/846783c12b7a8da2fc4f0636bb1025bc03a71730/pkgs/development/python-modules/paddlepaddle/default.nix#L13
- `python3Packages.tensorflow-build`: https://github.com/NixOS/nixpkgs/blob/846783c12b7a8da2fc4f0636bb1025bc03a71730/pkgs/top-level/python-packages.nix#L17604
- `python3Packages.tensorrt`: https://github.com/NixOS/nixpkgs/blob/846783c12b7a8da2fc4f0636bb1025bc03a71730/pkgs/top-level/python-packages.nix#L17671

I don't believe this increase to be a cause for concern for most users.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/406568
base-commit: 303f74696dc3d834455c9d2ab99066f4e73f824b
