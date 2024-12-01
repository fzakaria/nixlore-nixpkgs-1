From: "M0rganeDev" <M0rganeDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: OpenCV
Date: Sun, 01 Dec 2024 14:34:42 +0000
Message-ID: <360781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360781
X-GitHub-Login: M0rganeDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build opencv (through being a dependency of another software like blender or aseprite, or as a system package)

## Build log
```
[ 51%] Linking CXX shared library ../../lib/libopencv_cudastereo.so
[ 51%] Built target opencv_cudastereo
[ 51%] Building NVCC (Device) object modules/cudafilters/CMakeFiles/cuda_compile_1.dir/src/cuda/cuda_compile_1_generated_row_filter.32sc1.cu.o
[ 51%] Building NVCC (Device) object modules/cudafilters/CMakeFiles/cuda_compile_1.dir/src/cuda/cuda_compile_1_generated_row_filter.32sc3.cu.o
[ 51%] Building NVCC (Device) object modules/cudafilters/CMakeFiles/cuda_compile_1.dir/src/cuda/cuda_compile_1_generated_row_filter.32sc4.cu.o
[ 51%] Building NVCC (Device) object modules/cudafilters/CMakeFiles/cuda_compile_1.dir/src/cuda/cuda_compile_1_generated_row_filter.8uc1.cu.o
[ 51%] Building NVCC (Device) object modules/cudafilters/CMakeFiles/cuda_compile_1.dir/src/cuda/cuda_compile_1_generated_row_filter.8uc3.cu.o
[ 51%] Building CXX object modules/cudafilters/CMakeFiles/opencv_cudafilters.dir/src/filtering.cpp.o
[ 51%] Linking CXX shared library ../../lib/libopencv_cudafilters.so
[ 51%] Built target opencv_cudafilters
make: *** [Makefile:166: all] Error 2
```
## Additional context

Updated my nix-channel from 24.05 to 24.11, went on to run sudo nixos-rebuild switch (with the relevant flake for my desktop computer). I'm using the proprietary nvidia driver (stable, then switched to beta because other people said it was a possible fix).

the compilation of opencv always fail after building opencv_cudafilters

If more informations are needed, please let me know, thanks !

edit, about 5 minutes later : turning off cuda support in `nixpkgs.config.cudaSupport` allowed me to build opencv, at the cost of rendering my workflow unusable (my problem for now), so it could be a cuda thing in opencv causing the issue

edit,about 2h later : turning off cuda support, rebuilding my system, and then rebuilding my system with cuda support fixed everything

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.59, NixOS, 24.11 (Vicuna), 24.11.20241105.4aa3656`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/sh0v21n9zc03b94qjj4jkkg5mbsjkpzr-source`

## Notify maintainers

@basvandijk

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360781
