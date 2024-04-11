From: "tymscar" <tymscar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Blender with CUDA
Date: Thu, 11 Apr 2024 23:27:00 +0000
Message-ID: <303489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303489
X-GitHub-Login: tymscar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
- Install blender with:
```nix
pkgs.blender.override { cudaSupport = true; };
```

### Build log

```console
error: builder for '/nix/store/bpyj55jlj444jv7z8b4b8b95bx8xv021-openimagedenoise-2.2.2.drv' failed with exit code 2;
       last 10 log lines:
       > [ 79%] Building CXX object devices/cpu/CMakeFiles/OpenImageDenoise_device_cpu.dir/cpu_device.cpp.o
       > [ 81%] Building CXX object devices/cpu/CMakeFiles/OpenImageDenoise_device_cpu.dir/cpu_image_copy.cpp.o
       > [ 81%] Building CXX object devices/cpu/CMakeFiles/OpenImageDenoise_device_cpu.dir/cpu_engine.cpp.o
       > [ 82%] Building CXX object devices/cpu/CMakeFiles/OpenImageDenoise_device_cpu.dir/cpu_pool.cpp.o
       > [ 83%] Building CXX object devices/cpu/CMakeFiles/OpenImageDenoise_device_cpu.dir/cpu_upsample.cpp.o
       > [ 84%] Building CXX object devices/cpu/CMakeFiles/OpenImageDenoise_device_cpu.dir/tasking.cpp.o
       > [ 85%] Building CXX object devices/cpu/CMakeFiles/OpenImageDenoise_device_cpu.dir/cpu_conv.cpp.o
       > [ 86%] Linking CXX shared library ../../libOpenImageDenoise_device_cpu.so
       > [ 86%] Built target OpenImageDenoise_device_cpu
       > make: *** [Makefile:156: all] Error 2
       For full logs, run 'nix log /nix/store/bpyj55jlj444jv7z8b4b8b95bx8xv021-openimagedenoise-2.2.2.drv'.
error: 1 dependencies of derivation '/nix/store/z01h8bg6ad60xcbrlhipfx8ckcqadx5k-blender-4.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k2z7n4z8rpiblzm01y6ikry6k6alzgqw-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ga947fk01r3n5k79gd1rn78h315dwpyb-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wvdrwg0nvg9k3kddidb39qd9haf1h2ip-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l33x6ziqzf047xm53a1fcic51jsyc6ln-etc.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-nvidia-x11-550.67-6.8.4.drv-1/NVIDIA-Linux-x86_64-550.67/kernel': Directory not empty                                                                                                                   
error: 1 dependencies of derivation '/nix/store/bcdxphgr5dvznjindh13w2hzi6v1j0ag-nixos-system-bender-24.05.20240408.4cba8b5.drv' failed to build
```

Here you can see the logs for OpenImageDenoise:
```console
[ 73%] Performing configure step for 'OpenImageDenoise_device_cuda'
loading initial cache file /build/source/build/devices/cuda/tmp/OpenImageDenoise_device_cuda-cache-Release.cmake
-- The CXX compiler identification is GNU 13.2.0
CMake Error at /nix/store/mbw6qprvn80p8k7z3lq44hnz6b332xf6-cmake-3.28.3/share/cmake-3.28/Modules/Internal/CMakeCUDAFindToolkit.cmake:3
7 (message):                                                                                                                         
  Could not find nvcc executable in path specified by
  CUDAToolkit_ROOT=/nix/store/m784c2rsx1gz5aj3lzy32k4rd5m1iv5g-cuda_cudart-12.2.140-dev;/nix/store/6wrzb2nldjw8rm9q2yvlwk53wb2hl2dn-cu
da_cccl-12.2.140-dev;/nix/store/677gn3v8lga776iv3ncqpw94l2f3xvq8-cuda_nvcc-12.2.140-dev                                              
Call Stack (most recent call first):
  /nix/store/mbw6qprvn80p8k7z3lq44hnz6b332xf6-cmake-3.28.3/share/cmake-3.28/Modules/CMakeDetermineCUDACompiler.cmake:89 (cmake_cuda_fi
nd_toolkit)                                                                                                                          
  CMakeLists.txt:17 (project)


-- Configuring incomplete, errors occurred!
```

### Additional context

Something similar seems to have been mentioned [here](https://github.com/NixOS/nixpkgs/issues/303046).

### Notify maintainers

@goibhniu @veprbl

### Metadata

```console
λ ~/ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.3, NixOS, 24.05 (Uakari), 24.05.20240403.fd281bd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/n2g5cqwv8qf5p6vjxny6pg3blbdij12k-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303489
