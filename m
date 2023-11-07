From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] cudaPackages.cuda-samples: misc bumps and fixups
Date: Tue, 07 Nov 2023 18:25:47 +0000
Message-ID: <266115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266115
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- Don't include `cuda-samples` in `cudaPackages_11_7` because there isn't a compatible release.
  - Better to have it absent than to throw and break evaluation in a way that can't easily be overridden.
- Fixes a bug where `backendStdenv` was always taken from the default `cudaPackages`, regardless of which version of `cudaPackages` was trying to build `cuda-samples`.
- Refactors to use `finalAttrs` instead of the `rec` keyword.
- Fixes CMake-related build failure for CUDA Packages 12.2+.
  - NOTE: This does not fix 12.0+ builds; see below.
- Adds CUDA team as maintainers.
- Switches to `autoAddOpenGLRunpathHook`.

> [!WARNING]
> Builds with CUDA Packages 12+ are currently failing with the following:
>
> ```console
> cuda-samples> /nix/store/x1254667lvjd1d760lhz0irxr9q40338-cudatoolkit-12.1.1/bin/nvcc -ccbin g++ -m64 -gencode arch=compute_50,code=compute_50 -o memMapIPCDrv helper_multiprocess.o memMapIpc.o -L/nix/store/x1254667lvjd1d760lhz0irxr9q40338-cudatoolkit-12.1.1/lib64/stubs -lcuda
> cuda-samples> /nix/store/x1254667lvjd1d760lhz0irxr9q40338-cudatoolkit-12.1.1/include/cuda/std/barrier(144): error: function "operator new" cannot be called with the given argument list
> cuda-samples>             argument types are: (unsigned long, cuda::std::__4::__barrier_base<cuda::std::__4::__empty_completion, 2> *)
> cuda-samples>           { new (&__b->__barrier) __barrier_base(__expected); }
> cuda-samples>             ^
> cuda-samples> 1 error detected in the compilation of "tf32TensorCoreGemm.cu".
> cuda-samples> make[1]: *** [Makefile:367: tf32TensorCoreGemm.o] Error 255
> ```
>
> I imagine this is unrelated to this PR -- the only reason it appears now is because this PR allows compilation with newer versions of CUDA. Prior to this PR, the version used was fixed to the version of `cudaPackages` defined at the top level in Nixpkgs, regardless of which `cudaPackages_*_*` was used.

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
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/266115
base-commit: a1c5519675d02c077a5a6eda0dcabe70adc018ad
