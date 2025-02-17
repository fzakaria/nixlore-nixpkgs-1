From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mxnet: remove cuda support
Date: Mon, 17 Feb 2025 18:44:48 +0000
Message-ID: <382891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382891
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mxnet is unmaintained, and requires cuda<=11 to compile. Currently, compiling mxnet with `cudaSupport = true` is marked broken. Instead, removed support completely from mxnet. Most projects are migrating away from mxnet, and nixpkgs will soon stop supporting these old cuda versions, so continued cuda functionality is not feasible.

mxnet with `cudaSupport = false` is unchanged.

However, mxnet still needs to have the cudatoolkit available or I get this error:
```
       > -- Compiling with OpenMP
       > -- Found OpenMP_C: -fopenmp (found version "4.5")
       > -- Found OpenMP_CXX: -fopenmp (found version "4.5")
       > -- Found OpenMP: TRUE (found version "4.5")
       > -- Found OpenBLAS libraries: /nix/store/zmdhvlpir63mv275pd2plh2qcpy2xv7x-openblas-0.3.28/lib/libopenblas.so
       > -- Found OpenBLAS include: /nix/store/w21yg93n8a7fz7xfrwyrpn236w5cadfr-openblas-0.3.28-dev/include
       > CMake Warning (dev) at /nix/store/r76f7ypmx49xi0fjrcvhxd42rdv3316x-opencv-4.9.0/lib/cmake/opencv4/OpenCVConfig.cmake:86 (find_package):
       >   Policy CMP0146 is not set: The FindCUDA module is removed.  Run "cmake
       >   --help-policy CMP0146" for policy details.  Use the cmake_policy command to
       >   set the policy and suppress this warning.
       >
       > Call Stack (most recent call first):
       >   /nix/store/r76f7ypmx49xi0fjrcvhxd42rdv3316x-opencv-4.9.0/lib/cmake/opencv4/OpenCVConfig.cmake:108 (find_host_package)
       >   CMakeLists.txt:420 (find_package)
       > This warning is for project developers.  Use -Wno-dev to suppress it.
       >
       > CMake Error at /nix/store/z3jpria4alpdl17nadqplcx5mdh05pkp-cmake-3.31.3/share/cmake-3.31/Modules/FindCUDA.cmake:883 (message):
       >   Specify CUDA_TOOLKIT_ROOT_DIR
       > Call Stack (most recent call first):
       >   /nix/store/r76f7ypmx49xi0fjrcvhxd42rdv3316x-opencv-4.9.0/lib/cmake/opencv4/OpenCVConfig.cmake:86 (find_package)
       >   /nix/store/r76f7ypmx49xi0fjrcvhxd42rdv3316x-opencv-4.9.0/lib/cmake/opencv4/OpenCVConfig.cmake:108 (find_host_package)
       >   CMakeLists.txt:420 (find_package)
```
I spent time time trying to fix this without adding cudatoolkit to mxnet, but I was not successful. I have tested that I can still compile `mxnet` and `python3Packages.mxnet` with `cudaSupport = true`

On the quest to run immich with cuda enabled: https://github.com/NixOS/nixpkgs/issues/352113

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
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
GitHub: https://github.com/NixOS/nixpkgs/pull/382891
base-commit: 1062db4d5871746c0245889973dd4d1d388c6479
