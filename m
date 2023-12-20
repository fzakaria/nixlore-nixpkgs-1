From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] cudaPackages: enable cross-compilation
Date: Wed, 20 Dec 2023 04:17:43 +0000
Message-ID: <275560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275560
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- Switches to `makeScopeWithSplicing'` to attempt to support cross-compilation
- Pushes additional configuration data (like `gpus.nix` and `nvcc-compatibilities.nix`) into the module system, allowing us to define its structure
- Module system handles simple data loading and transformation necessary for us to produce package sets from manifests or `releases.nix` expressions
- Allows users to override certain configuration options through use of the module system (see the module evaluation performed in `pkgs/top-level/cuda-packages.nix`
- Result of module system evaluation of data is available as the `config` attribute in each CUDA package set
- Instead of evaluating the modules once for each group of packages (CUDA redist, CuTensor, CuDNN, TensorRT, etc.) and CUDA version, the modules are now evaluated *once* and re-used by each CUDA package set
- Recurse into all CUDA package sets by default
- Additional cleanups and refactoring

To-do:

- [ ] Ensure cross-compilation works as expected
- [ ] If one squints, the genericManifest wrapper in `pkgs/top-level/cuda-packages.nix` is *very* similar to the multiplexed builder -- investigate further
- [ ] Better describe dynamic `platforms` and our use of `badPlatforms` as a way of getting around not being able to express combinations of target CUDA version and GPU capabilities as *distinct* platforms
- [ ] Update documentation to describe what belongs in the module system (raw data like manifest files, `releases.nix` expressions, paths to fixup functions or shims) and what belongs in `pkgs/top-level/cuda-packages.nix` (actual package set construction)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/275560
base-commit: c12258b6e3a3f039262f35a4a19a215f5d1ebc03
