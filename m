From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/33]_rocmPackages.*_5.7.1=E2=86=92_6.0.2?=
Date: Sat, 02 Mar 2024 16:45:48 +0000
Message-ID: <287846.c1974848059@nixpkgs.nixlore.dev>
In-Reply-To: <287846@nixpkgs.nixlore.dev>
References: <287846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287846#issuecomment-1974848059
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`opensyclWithRocm` is broken due to the old version of ROCm. https://github.com/AdaptiveCpp/AdaptiveCpp/commit/3952b468c9da89edad9dff953cdcab0a3c3bf78c. My plan is to keep building this against ROCm 5.7.

```
[ 90%] Building CXX object src/runtime/CMakeFiles/rt-backend-hip.dir/hip/hip_hardware_manager.cpp.o
[ 92%] Building CXX object src/runtime/CMakeFiles/rt-backend-hip.dir/hip/hip_backend.cpp.o
[ 93%] Building CXX object src/runtime/CMakeFiles/rt-backend-hip.dir/hip/hip_code_object.cpp.o
/build/source/src/runtime/hip/hip_allocator.cpp:144:35: error: no member named 'memoryType' in 'hipPointerAttribute_t'
  out.is_optimized_host = attribs.memoryType == hipMemoryTypeHost;
                          ~~~~~~~ ^
1 error generated.
make[2]: *** [src/runtime/CMakeFiles/rt-backend-hip.dir/build.make:132: src/runtime/CMakeFiles/rt-backend-hip.dir/hip/hip_allocator.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
```

`magma` probably fails for a similar reason, and will be handled similarly.

```
[257/3332] Building CXX object CMakeFiles/magma.dir/src/zpotf2_vbatched.cpp.o
[258/3332] Building CXX object CMakeFiles/magma.dir/interface_hip/blas_z_v2.cpp.o
FAILED: CMakeFiles/magma.dir/interface_hip/blas_z_v2.cpp.o 
/nix/store/4ic7l20hx0508q6gks795hp65npllmik-clr-6.0.2/bin/hipcc -DUSE_PROF_API=1 -D__HIP_PLATFORM_AMD__=1 -Dmagma_EXPORTS -I/build/magma-2.7.2/build/include -I/build/magma-2.7.2/include -I/build/magma-2.7.2/control -I/build/magma-2.7.2/magmablas_hip -I/build/magma-2.7.2/sparse_hip/include -I/build/magma-2.7.2/sparse_hip/control -I/build/magma-2.7.2/testing -std=c++11 -DADD_ -fopenmp=libomp -Wall -Wno-unused-function -O3 -DNDEBUG -fPIC -MD -MT CMakeFiles/magma.dir/interface_hip/blas_z_v2.cpp.o -MF CMakeFiles/magma.dir/interface_hip/blas_z_v2.cpp.o.d -o CMakeFiles/magma.dir/interface_hip/blas_z_v2.cpp.o -c /build/magma-2.7.2/interface_hip/blas_z_v2.cpp
/build/magma-2.7.2/interface_hip/blas_z_v2.cpp:1853:9: error: no matching function for call to 'hipblasZtrmm'
        hipblasZtrmm(
        ^~~~~~~~~~~~
/nix/store/kw5m73874x1bzkamdws0w41z70xpilrz-hipblas-6.0.2/include/hipblas/hipblas.h:17918:32: note: candidate function not viable: requires 14 arguments, but 12 were provided
HIPBLAS_EXPORT hipblasStatus_t hipblasZtrmm(hipblasHandle_t             handle,
                               ^
1 error generated when compiling for gfx906.
[259/3332] Building CXX object CMakeFiles/magma.dir/src/zpotrf_panel_vbatched.cpp.o
[260/3332] Building CXX object CMakeFiles/magma.dir/interface_hip/interface.cpp.o
FAILED: CMakeFiles/magma.dir/interface_hip/interface.cpp.o 
/nix/store/4ic7l20hx0508q6gks795hp65npllmik-clr-6.0.2/bin/hipcc -DUSE_PROF_API=1 -D__HIP_PLATFORM_AMD__=1 -Dmagma_EXPORTS -I/build/magma-2.7.2/build/include -I/build/magma-2.7.2/include -I/build/magma-2.7.2/control -I/build/magma-2.7.2/magmablas_hip -I/build/magma-2.7.2/sparse_hip/include -I/build/magma-2.7.2/sparse_hip/control -I/build/magma-2.7.2/testing -std=c++11 -DADD_ -fopenmp=libomp -Wall -Wno-unused-function -O3 -DNDEBUG -fPIC -MD -MT CMakeFiles/magma.dir/interface_hip/interface.cpp.o -MF CMakeFiles/magma.dir/interface_hip/interface.cpp.o.d -o CMakeFiles/magma.dir/interface_hip/interface.cpp.o -c /build/magma-2.7.2/interface_hip/interface.cpp
/build/magma-2.7.2/interface_hip/interface.cpp:216:65: error: no member named 'gcnArch' in 'hipDeviceProp_tR0600'
                    g_magma_devices[dev].cuda_arch       = prop.gcnArch;
                                                           ~~~~ ^
/build/magma-2.7.2/interface_hip/interface.cpp:467:22: error: no member named 'gcnArch' in 'hipDeviceProp_tR0600'
                prop.gcnArch );
                ~~~~ ^
/build/magma-2.7.2/interface_hip/interface.cpp:531:30: error: no member named 'memoryType' in 'hipPointerAttribute_t'
                return (attr.memoryType == hipMemoryTypeDevice);
                        ~~~~ ^
3 errors generated when compiling for gfx906.
```
