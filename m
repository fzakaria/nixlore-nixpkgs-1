From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] rPackages: compile r-torch from source
Date: Thu, 26 Sep 2024 07:07:51 +0000
Message-ID: <344593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344593
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

The R package `torch` provides an R interface to `libtorch`, without calling intermediate python code for speed. `torch` can be compiled with CUDA support, allowing R users to work on GPUs. Currently, `torch` is broken in master but not marked as such.

`torch` has a relatively complex setup for an R package. The R code includes an interface to a compiled library, `liblantern`, which interfaces with the API of `libtorch`. CUDA support can be compiled in. During installation, the R code is built, but if the env variable `BUILD_LANTERN` is set to `1`, `torch` will attempt to compile `liblantern` as well. Otherwise, during first use of the package, `torch` will attempt to either build or fetch binaries for `liblantern` and `libtorch`. The fetched binaries need to be patched to work with Nix and NixOS, and the default installation directory is probably in the nix store, so the binaries have to be present during the nix build.

In #271342, I succeeded in downloading the binaries during the build phase and patching them, and I was able to get work done on my local machine with GPU acceleration. I also managed to use the same PR code to run `torch` on an HPC cluster using nix-gl-host.

More recently, #328980 took another approach to downloading the binaries. When `torch` is downloaded as a precompiled binary from CRAN, rather than as source code,  `liblantern` and `libtorch` are included. The binaries still need patching, but the nix code is cleaner, as the correct versions are already bundled together.

Using precompiled binaries in Nixpkgs is not ideal, it goes against the spirit of nixpkgs, as well as duplicating `libtorch` and related CUDA libraries in the nix store. However, `torch` is packaged on CRAN, and therefore it is provided by nixpkgs. It would be a confusing user experience for one CRAN package to require an unusual installation, such as setting up an overlay. I recommend merging one of the binary solutions when they are ready.

This PR aims to compile `torch` and `liblantern` from source, making use of the exisitng CUDA libraries and `libtorch` in nixpkgs. It would make #328980 and #271342 redundant if we can succeed. This PR is a draft because `liblantern` fails to build, and I would like to work with @SomeoneSerge to fix it.

The current issues:

- [ ] `liblantern` fails to build. Build logs below.
- [ ] Nixpkgs does not provide `libtorch` version 2.0.1, which `liblantern` expects
- [ ] CMake warns that the kineto library is not found. As kineto is a monitoring library that `liblantern` does not appear to use, I have not addressed this yet.

Some surprises I encountered while getting this PR to it's current state:

- [X] `liblantern` seems to have a bug in the CMake configuration files. Fixed by substituteInPlace
- [X] The source code on CRAN has the `liblantern` source stripped out. Fixed by overriding the `src` attribute to point to the git repo.
- [X] libtorch-bin in nixpkgs was missing a header file. Fixed by switching to `torchWithCuda.dev`
- [X] CUDA v11 complains about using Gcc>11. Apparently #218265 fixes the GCC version used with CUDA, but gcc11 needed to be included as a build input.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/344593
base-commit: 7b067a12a807aa58ac65d397f15db7cd4af8316e
