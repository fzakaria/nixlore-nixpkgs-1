From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Mon, 12 May 2025 18:30:13 +0000
Message-ID: <406531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broadly, this PR does these things:

- Introduces a new top-level attribute, `_cuda`, which consolidates CUDA package set backbone (static data, configurations, utility functions, etc. required to create a CUDA package set)
- Removes things from the CUDA package set fixed point which should be supplied by `callPackage` and the `newScope` used to construct the package set (i.e., `_cuda.bootstrapData`, `_cuda.fixups`)
- Aligns language regarding redistributables: `redist arch` has been changed to `redist system` to better mirror `nix system`, as both are two-tuple system configs
- Rewrites `cudaPackages.backendStdenv`

This PR is a step toward landing more improvements from https://github.com/ConnorBaker/cuda-packages and merging the changes in #406740.

This PR presents largely organizational changes, but does cause rebuilds due to changes in the default selection of CUDA capabilities (see the section under `_cuda.lib`).

The `_cuda` attribute and all that it contains is introduced to enable re-use out of tree. For the time being, it is provided without any guarantee of stability.

### `_cuda.fixups`

- `fixups` is moved to `_cuda.fixups`
- `_cuda.fixups` is removed from CUDA package sets and exists only at top-level to make clear it exists outside of any CUDA package set's fixed point

### `_cuda.bootstrapData`

- GPU capabilities are rewritten to include more information, updated with new architectures and feature sets, and brought under `_cuda.bootstrapData.cudaCapabilityToInfo` (`pkgs/development/cuda-modules/_cuda/db/bootstrap/cuda.nix`)
- NVCC compatibilities are rewritten to group versions for host compilers under an attribute set rather than using a string prefix and brought under `_cuda.bootstrapData.nvccCompatibilities` (`pkgs/development/cuda-modules/_cuda/db/bootstrap/nvcc.nix`)
- Additional commonly used data are available (e.g., `redistNames`, `redistUrlPrefix`)

### `_cuda.lib`

Constructing out-of-tree package sets for CUDA packages is difficult and typically requires vendoring large numbers of files to be able to benefit from the machinery we (the CUDA team) have built. `_cuda.lib` provides an interface through which out-of-tree consumers of Nixpkgs can access the same machinery we use. (Data and configuration re-use are enabled by `_cuda.bootstrapData` and `_cuda.fixups`.)

`_cuda.lib` also serves to centralize and document a number of ad-hoc functionalities created in the CUDA package set. For example, many of the functions which had been lumped into `flags.nix` are now available in `_cuda.lib`.

Due to its recency, very little of `_cuda.lib` is provided as a stable API. Many functions are only used internally at the moment (they are prefixed with an `_`) and are provided without guarantees of stability or correctness. They are however, available for use given their utility.

#### Changes to the default set of CUDA capabilities

Previously, the set of default capabilities for CUDA 12.8 were

```
6.0 6.1 7.0 7.5 8.0 8.6 8.9 9.0 9.0a 10.0 12.0
```

They are now

```
            7.5 8.0 8.6 8.9 9.0      10.0 12.0
```

Given the number of capabilities introduced by the last few releases, dropping older capabilities becomes a necessity to keep the amount of device code generated small enough to link against. (There is a 2GB limit.) Since recent TensorRT releases have deprecated and no dropped support for `6.0` through `7.0`, it makes sense to drop them from the default set of capabilities.

Additionally, the inclusion of architecture-specific capabilities, like `9.0a`, have been removed from the default collection of targets, as they are not meant to be used with other capabilities without careful guarding in source (a feature only discussed in 12.9[^1]).

### `cudaPackages.backendStdenv`

The changes made to `backendStdenv` enable evaluation-time checking of certain common mistakes. Additionally, it provides a single point of access to common attributes describing the CUDA package set, such as:

- `nvccHostCCMatchesStdenvCC`: whether the current `stdenv` matches the version which will be provided to NVCC
- `hostNixSystem`: an alias to `stdenv.hostPlatform.system`
- `hostRedistSystem`: the NVIDIA equivalent of `hostNixSystem`
- `cudaCapabilities`: the resolved collection of CUDA capabilities `cudaPackages.flags`'s attributes target
- `hasJetsonCudaCapability`: whether `cudaCapabilities` contains a capability belonging to a Jetson device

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

[^1]: https://developer.nvidia.com/blog/nvidia-blackwell-and-nvidia-cuda-12-9-introduce-family-specific-architecture-features/#architecture-specific_features

---
GitHub: https://github.com/NixOS/nixpkgs/pull/406531
base-commit: 495e5187df01bad31fbe7faf4bc20feade7132d8
