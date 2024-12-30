From: "AngriestSCV" <AngriestSCV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: blender
Date: Mon, 30 Dec 2024 17:22:44 +0000
Message-ID: <369456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369456
X-GitHub-Login: AngriestSCV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build blender with cuaSupport:
```
(blender.override {
    cudaSupport = true;
})
```
## Build log

Build Log
```
... (the log is > 6 MB, but the end looks useful)
[ 61%] Building CXX object extern/ceres/CMakeFiles/extern_ceres.dir/internal/ceres/generated/schur_eliminator_2_4_8.cc.o
[ 61%] Building CXX object extern/ceres/CMakeFiles/extern_ceres.dir/internal/ceres/generated/schur_eliminator_2_4_9.cc.o
[ 61%] Building CXX object extern/ceres/CMakeFiles/extern_ceres.dir/internal/ceres/generated/schur_eliminator_2_4_d.cc.o
[ 61%] Building CXX object extern/ceres/CMakeFiles/extern_ceres.dir/internal/ceres/generated/schur_eliminator_2_d_d.cc.o
[ 61%] Building CXX object extern/ceres/CMakeFiles/extern_ceres.dir/internal/ceres/generated/schur_eliminator_3_3_3.cc.o
[ 61%] Building CXX object extern/ceres/CMakeFiles/extern_ceres.dir/internal/ceres/generated/schur_eliminator_4_4_2.cc.o
[ 61%] Building CXX object extern/ceres/CMakeFiles/extern_ceres.dir/internal/ceres/generated/schur_eliminator_4_4_3.cc.o
[ 61%] Building CXX object extern/ceres/CMakeFiles/extern_ceres.dir/internal/ceres/generated/schur_eliminator_4_4_4.cc.o
[ 61%] Building CXX object extern/ceres/CMakeFiles/extern_ceres.dir/internal/ceres/generated/schur_eliminator_4_4_d.cc.o
[ 61%] Linking CXX static library ../../lib/libextern_ceres.a
[ 61%] Built target extern_ceres
[ 61%] Generating kernel_sm_50.cubin.zst
[ 61%] Generating kernel_sm_52.cubin.zst
[ 61%] Generating kernel_sm_60.cubin.zst
[ 61%] Generating kernel_sm_61.cubin.zst
[ 61%] Generating kernel_sm_70.cubin.zst
[ 61%] Generating kernel_sm_75.cubin.zst
[ 61%] Generating kernel_sm_86.cubin.zst
[ 61%] Generating kernel_sm_89.cubin.zst
[ 61%] Built target cycles_kernel_cuda
[ 61%] Generating kernel_optix.ptx
[ 61%] Generating kernel_optix_shader_raytrace.ptx
In file included from /nix/store/pjwsmd212zhpriymn116xfl95zqxcwz5-cuda_cudart-12.4.99-dev/include/cuda_runtime.h:82,
                 from <command-line>:
/nix/store/vnwm837kbwv0ckf1xbjs6zx9vddcjz8d-cuda_nvcc-12.4.99/include/crt/host_config.h:143:2: error: #error -- unsupported GNU version! gcc versions later than 13 are not supported! The nvcc flag '-allow-unsupported-compiler' can be used to override this version check; however, using an unsupported host compiler may cause compilation failure or incorrect run time execution. Use at your own risk.
  143 | #error -- unsupported GNU version! gcc versions later than 13 are not supported! The nvcc flag '-allow-unsupported-compiler' can be used to override this version check; however, using an unsupported host compiler may cause compilation failure or incorrect run time execution. Use at your own risk.
      |  ^~~~~
In file included from /nix/store/pjwsmd212zhpriymn116xfl95zqxcwz5-cuda_cudart-12.4.99-dev/include/cuda_runtime.h:82,
                 from <command-line>:
/nix/store/vnwm837kbwv0ckf1xbjs6zx9vddcjz8d-cuda_nvcc-12.4.99/include/crt/host_config.h:143:2: error: #error -- unsupported GNU version! gcc versions later than 13 are not supported! The nvcc flag '-allow-unsupported-compiler' can be used to override this version check; however, using an unsupported host compiler may cause compilation failure or incorrect run time execution. Use at your own risk.
  143 | #error -- unsupported GNU version! gcc versions later than 13 are not supported! The nvcc flag '-allow-unsupported-compiler' can be used to override this version check; however, using an unsupported host compiler may cause compilation failure or incorrect run time execution. Use at your own risk.
      |  ^~~~~
make[2]: *** [intern/cycles/kernel/CMakeFiles/cycles_kernel_optix.dir/build.make:327: intern/cycles/kernel/kernel_optix.ptx] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [intern/cycles/kernel/CMakeFiles/cycles_kernel_optix.dir/build.make:576: intern/cycles/kernel/kernel_optix_shader_raytrace.ptx] Error 1
make[1]: *** [CMakeFiles/Makefile2:3810: intern/cycles/kernel/CMakeFiles/cycles_kernel_optix.dir/all] Error 2
make: *** [Makefile:166: all] Error 2
error: builder for '/nix/store/lvx8jvhm518wb1dmhalgbp2adglzydwa-blender-4.3.2.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/r8kv7v6yx6fz313655f5z42bfs0z9pqy-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k7cw5wqyy3khmycq99qd8c82snpiak4k-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2aiplicv2xzp8wkqkc5cq0xvfcymx5n3-nixos-system-hydralisk-25.05beta729683.88195a94f390.drv' failed to build

```
## Additional context

This does work on stable.
Disabling Cuda also allows it to work

## Metadata

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 25.05 (Warbler), 25.05beta729082.634fd4680144`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos, nixos-stable-24.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

$ sudo nix-channel --list
nixos https://nixos.org/channels/nixos-unstable
nixos-stable https://nixos.org/channels/nixos-24.05
nixos-unstable https://nixos.org/channels/nixos-unstable

## Notify maintainers

@amarshall

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369456
