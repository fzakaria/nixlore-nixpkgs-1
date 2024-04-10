From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ollama with CUDA
Date: Wed, 10 Apr 2024 08:05:36 +0000
Message-ID: <303046.c2046831469@nixpkgs.nixlore.dev>
In-Reply-To: <303046@nixpkgs.nixlore.dev>
References: <303046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303046#issuecomment-2046831469
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Blender with cuda is also broekn maybe it is linked ?

I enabled cuda with this `(blender.override { cudaSupport = true; })`

build log
```
Sourcing setup-cuda-hook
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/4xv426wpwyj54nrfmpyff7218ylm8c1a-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
applying patch /nix/store/922qaxfmdgjhk64sx6gqx2iqdxkn3401-cuda.patch
patching file devices/CMakeLists.txt
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
Executing setupCUDAToolkitCompilers
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/9fy4109a1zgwnk9gwy8fq1kynd7629mp-openimagedenoise-2.2.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/9fy4109a1zgwnk9gwy8fq1kynd7629mp-openimagedenoise-2.2.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/9fy4109a1zgwnk9gwy8fq1kynd7629mp-openimagedenoise-2.2.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/9fy4109a1zgwnk9gwy8fq1kynd7629mp-openimagedenoise-2.2.2/share/doc/OpenImageDenoise -DCMAKE_INSTALL_INFODIR=/nix/store/9fy4109a1zgwnk9gwy8fq1kynd7629mp-openimagedenoise-2.2.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/9fy4109a1zgwnk9gwy8fq1kynd7629mp-openimagedenoise-2.2.2/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/9fy4109a1zgwnk9gwy8fq1kynd7629mp-openimagedenoise-2.2.2/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/9fy4109a1zgwnk9gwy8fq1kynd7629mp-openimagedenoise-2.2.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/9fy4109a1zgwnk9gwy8fq1kynd7629mp-openimagedenoise-2.2.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/9fy4109a1zgwnk9gwy8fq1kynd7629mp-openimagedenoise-2.2.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/9fy4109a1zgwnk9gwy8fq1kynd7629mp-openimagedenoise-2.2.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/ac1hb5dc2z4biwgy8mjrhlifffkkrvdq-gcc-wrapper-13.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/ac1hb5dc2z4biwgy8mjrhlifffkkrvdq-gcc-wrapper-13.2.0/bin/ranlib -DCMAKE_AR=/nix/store/ac1hb5dc2z4biwgy8mjrhlifffkkrvdq-gcc-wrapper-13.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/9fy4109a1zgwnk9gwy8fq1kynd7629mp-openimagedenoise-2.2.2 -DOIDN_DEVICE_CUDA:BOOL=TRUE -DTBB_INCLUDE_DIR:STRING=/nix/store/zw6p7cv8ya93c8zjmwyr1bh4pml77yil-tbb-2020.3-dev/include -DTBB_ROOT:STRING=/nix/store/n1ixg77c3xshkng1d5nknhpknx7y7ffc-tbb-2020.3 -DCUDAToolkit_INCLUDE_DIR=/nix/store/m784c2rsx1gz5aj3lzy32k4rd5m1iv5g-cuda_cudart-12.2.140-dev/include;/nix/store/6wrzb2nldjw8rm9q2yvlwk53wb2hl2dn-cuda_cccl-12.2.140-dev/include;/nix/store/677gn3v8lga776iv3ncqpw94l2f3xvq8-cuda_nvcc-12.2.140-dev/include -DCUDAToolkit_ROOT=/nix/store/m784c2rsx1gz5aj3lzy32k4rd5m1iv5g-cuda_cudart-12.2.140-dev;/nix/store/6wrzb2nldjw8rm9q2yvlwk53wb2hl2dn-cuda_cccl-12.2.140-dev;/nix/store/677gn3v8lga776iv3ncqpw94l2f3xvq8-cuda_nvcc-12.2.140-dev -DCUDA_HOST_COMPILER=/nix/store/63z0cql37dljbszd4fbwrpnhskc00kp4-gcc-wrapper-12.3.0/bin/c++ -DCMAKE_CUDA_HOST_COMPILER=/nix/store/63z0cql37dljbszd4fbwrpnhskc00kp4-gcc-wrapper-12.3.0/bin/c++ 
-- The C compiler identification is GNU 13.2.0
-- The CXX compiler identification is GNU 13.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/ac1hb5dc2z4biwgy8mjrhlifffkkrvdq-gcc-wrapper-13.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/ac1hb5dc2z4biwgy8mjrhlifffkkrvdq-gcc-wrapper-13.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found Python: /nix/store/gd3shnza1i50zn8zs04fa729ribr88m9-python3-3.11.8/bin/python3.11 (found version "3.11.8") found components: Interpreter 
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE  
-- Could NOT find TBB (missing: TBB_DIR)
-- Looking for TBB components tbb; ()
-- Found TBB version 2020.3 at /nix/store/n1ixg77c3xshkng1d5nknhpknx7y7ffc-tbb-2020.3
-- Found Intel SPMD Compiler (ISPC): /nix/store/376iwj0v3d503xaahhysf9vzdijylyhb-ispc-1.23.0/bin/ispc
-- Configuring done (2.9s)
-- Generating done (0.1s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025
    CUDAToolkit_INCLUDE_DIR
    CUDA_HOST_COMPILER

[0m
-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
build flags: -j12 SHELL=/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/bash
[  1%] [34m[1mGenerating CXX source files from blob ../weights/rt_alb.tza[0m
[  2%] [34m[1mGenerating CXX source files from blob ../weights/rtlightmap_hdr.tza[0m
[  3%] [34m[1mGenerating CXX source files from blob ../weights/rt_hdr.tza[0m
[  4%] [34m[1mGenerating CXX source files from blob ../weights/rt_hdr_alb.tza[0m
[  5%] [34m[1mGenerating CXX source files from blob ../weights/rt_ldr_calb_cnrm.tza[0m
[  7%] [34m[1mGenerating CXX source files from blob ../weights/rt_hdr_alb_nrm.tza[0m
[  8%] [34m[1mGenerating CXX source files from blob ../weights/rt_ldr_alb.tza[0m
[  9%] [34m[1mGenerating CXX source files from blob ../weights/rt_ldr_alb_nrm.tza[0m
[ 10%] [34m[1mGenerating CXX source files from blob ../weights/rt_hdr_calb_cnrm.tza[0m
[ 10%] [34m[1mGenerating CXX source files from blob ../weights/rt_ldr.tza[0m
[ 11%] [34m[1mGenerating CXX source files from blob ../weights/rt_nrm.tza[0m
[ 12%] [32mBuilding CXX object common/CMakeFiles/OpenImageDenoise_common.dir/common.cpp.o[0m
[ 13%] [32mBuilding CXX object common/CMakeFiles/OpenImageDenoise_common.dir/half.cpp.o[0m
[ 14%] [32mBuilding CXX object common/CMakeFiles/OpenImageDenoise_common.dir/oidn_utils.cpp.o[0m
[ 15%] [34m[1mGenerating CXX source files from blob ../weights/rtlightmap_dir.tza[0m
[ 16%] [32mBuilding CXX object common/CMakeFiles/OpenImageDenoise_common.dir/platform.cpp.o[0m
[ 16%] Built target OpenImageDenoise_common
[ 19%] [32mBuilding CXX object CMakeFiles/OpenImageDenoise_weights.dir/weights/rt_hdr_calb_cnrm.cpp.o[0m
[ 19%] [32mBuilding CXX object CMakeFiles/OpenImageDenoise_weights.dir/weights/rt_ldr.cpp.o[0m
[ 20%] [32mBuilding CXX object CMakeFiles/OpenImageDenoise_weights.dir/weights/rt_hdr_alb_nrm.cpp.o[0m
[ 20%] [32mBuilding CXX object CMakeFiles/OpenImageDenoise_weights.dir/weights/rt_alb.cpp.o[0m
[ 21%] [32mBuilding CXX object CMakeFiles/OpenImageDenoise_weights.dir/weights/rt_ldr_alb_nrm.cpp.o[0m
[ 23%] [32mBuilding CXX object CMakeFiles/OpenImageDenoise_weights.dir/weights/rt_hdr_alb.cpp.o[0m
[ 23%] [32mBuilding CXX object CMakeFiles/OpenImageDenoise_weights.dir/weights/rt_hdr.cpp.o[0m
[ 24%] [32mBuilding CXX object CMakeFiles/OpenImageDenoise_weights.dir/weights/rt_ldr_alb.cpp.o[0m
[ 25%] [32mBuilding CXX object CMakeFiles/OpenImageDenoise_weights.dir/weights/rtlightmap_dir.cpp.o[0m
[ 26%] [32mBuilding CXX object CMakeFiles/OpenImageDenoise_weights.dir/weights/rtlightmap_hdr.cpp.o[0m
[ 27%] [32mBuilding CXX object CMakeFiles/OpenImageDenoise_weights.dir/weights/rt_ldr_calb_cnrm.cpp.o[0m
[ 28%] [32mBuilding CXX object CMakeFiles/OpenImageDenoise_weights.dir/weights/rt_nrm.cpp.o[0m
[ 28%] Built target OpenImageDenoise_weights
[ 29%] [32mBuilding CXX object core/CMakeFiles/OpenImageDenoise_core.dir/buffer.cpp.o[0m
[ 30%] [32mBuilding CXX object core/CMakeFiles/OpenImageDenoise_core.dir/concat_conv_chw.cpp.o[0m
[ 31%] [32mBuilding CXX object core/CMakeFiles/OpenImageDenoise_core.dir/concat_conv.cpp.o[0m
[ 32%] [32mBuilding CXX object core/CMakeFiles/OpenImageDenoise_core.dir/color.cpp.o[0m
[ 33%] [32mBuilding CXX object core/CMakeFiles/OpenImageDenoise_core.dir/context.cpp.o[0m
[ 34%] [32mBuilding CXX object core/CMakeFiles/OpenImageDenoise_core.dir/arena.cpp.o[0m
[ 36%] [32mBuilding CXX object core/CMakeFiles/OpenImageDenoise_core.dir/arena_planner.cpp.o[0m
[ 36%] [32mBuilding CXX object core/CMakeFiles/OpenImageDenoise_core.dir/concat_conv_hwc.cpp.o[0m
[ 37%] [32mBuilding CXX object core/CMakeFiles/OpenImageDenoise_core.dir/conv.cpp.o[0m
[ 38%] [32mBuilding CXX object core/CMakeFiles/OpenImageDenoise_core.dir/exception.cpp.o[0m
[ 39%] [32mBuilding CXX object core/CMakeFiles/OpenImageDenoise_core.dir/device.cpp.o[0m
[ 40%] [32mBuilding CXX object core/CMakeFiles/OpenImageDenoise_core.dir/engine.cpp.o[0m
[ 41%] [32mBuilding CXX object core/CMakeFiles/OpenImageDenoise_core.dir/filter.cpp.o[0m
[ 42%] [32mBuilding CXX object core/CMakeFiles/OpenImageDenoise_core.dir/graph.cpp.o[0m
[ 43%] [32mBuilding CXX object core/CMakeFiles/OpenImageDenoise_core.dir/heap.cpp.o[0m
[ 44%] [32mBuilding CXX object core/CMakeFiles/OpenImageDenoise_core.dir/image.cpp.o[0m
[ 45%] [32mBuilding CXX object core/CMakeFiles/OpenImageDenoise_core.dir/input_process.cpp.o[0m
[ 46%] [32mBuilding CXX object core/CMakeFiles/OpenImageDenoise_core.dir/module.cpp.o[0m
[ 47%] [32mBuilding CXX object core/CMakeFiles/OpenImageDenoise_core.dir/output_process.cpp.o[0m
[ 48%] [32mBuilding CXX object core/CMakeFiles/OpenImageDenoise_core.dir/pool.cpp.o[0m
[ 49%] [32mBuilding CXX object core/CMakeFiles/OpenImageDenoise_core.dir/progress.cpp.o[0m
[ 50%] [32mBuilding CXX object core/CMakeFiles/OpenImageDenoise_core.dir/rt_filter.cpp.o[0m
[ 51%] [32mBuilding CXX object core/CMakeFiles/OpenImageDenoise_core.dir/rtlightmap_filter.cpp.o[0m
[ 52%] [32mBuilding CXX object core/CMakeFiles/OpenImageDenoise_core.dir/subdevice.cpp.o[0m
[ 53%] [32mBuilding CXX object core/CMakeFiles/OpenImageDenoise_core.dir/tensor.cpp.o[0m
[ 54%] [32mBuilding CXX object core/CMakeFiles/OpenImageDenoise_core.dir/tensor_reorder.cpp.o[0m
[ 55%] [32mBuilding CXX object core/CMakeFiles/OpenImageDenoise_core.dir/thread.cpp.o[0m
[ 56%] [32mBuilding CXX object core/CMakeFiles/OpenImageDenoise_core.dir/tza.cpp.o[0m
[ 57%] [32mBuilding CXX object core/CMakeFiles/OpenImageDenoise_core.dir/unet_filter.cpp.o[0m
[ 58%] [32mBuilding CXX object core/CMakeFiles/OpenImageDenoise_core.dir/upsample.cpp.o[0m
[ 59%] [32m[1mLinking CXX shared library ../libOpenImageDenoise_core.so[0m
[ 59%] Built target OpenImageDenoise_core
[ 60%] [34m[1mBuilding ISPC object devices/cpu/CMakeFiles/OpenImageDenoise_device_cpu.dir/cpu_autoexposure.dev.o[0m
[ 61%] [34m[1mBuilding ISPC object devices/cpu/CMakeFiles/OpenImageDenoise_device_cpu.dir/color.dev.o[0m
[ 62%] [34m[1mBuilding ISPC object devices/cpu/CMakeFiles/OpenImageDenoise_device_cpu.dir/cpu_conv.dev.o[0m
[ 63%] [34m[1mBuilding ISPC object devices/cpu/CMakeFiles/OpenImageDenoise_device_cpu.dir/cpu_image_copy.dev.o[0m
[ 64%] [34m[1mBuilding ISPC object devices/cpu/CMakeFiles/OpenImageDenoise_device_cpu.dir/cpu_upsample.dev.o[0m
[ 66%] [34m[1mBuilding ISPC object devices/cpu/CMakeFiles/OpenImageDenoise_device_cpu.dir/cpu_output_process.dev.o[0m
[ 66%] [34m[1mBuilding ISPC object devices/cpu/CMakeFiles/OpenImageDenoise_device_cpu.dir/platform.dev.o[0m
[ 67%] [34m[1mBuilding ISPC object devices/cpu/CMakeFiles/OpenImageDenoise_device_cpu.dir/cpu_pool.dev.o[0m
[ 68%] [34m[1mBuilding ISPC object devices/cpu/CMakeFiles/OpenImageDenoise_device_cpu.dir/cpu_input_process.dev.o[0m
[ 68%] [32mBuilding CXX object api/CMakeFiles/OpenImageDenoise.dir/api.cpp.o[0m
[ 69%] [34m[1mCreating directories for 'OpenImageDenoise_device_cuda'[0m
[ 70%] [34m[1mNo download step for 'OpenImageDenoise_device_cuda'[0m
[ 71%] [34m[1mNo update step for 'OpenImageDenoise_device_cuda'[0m
[ 72%] [34m[1mNo patch step for 'OpenImageDenoise_device_cuda'[0m
[ 73%] [34m[1mPerforming configure step for 'OpenImageDenoise_device_cuda'[0m
loading initial cache file /build/source/build/devices/cuda/tmp/OpenImageDenoise_device_cuda-cache-Release.cmake
-- The CXX compiler identification is GNU 13.2.0
[31mCMake Error at /nix/store/mbw6qprvn80p8k7z3lq44hnz6b332xf6-cmake-3.28.3/share/cmake-3.28/Modules/Internal/CMakeCUDAFindToolkit.cmake:37 (message):
  Could not find nvcc executable in path specified by
  CUDAToolkit_ROOT=/nix/store/m784c2rsx1gz5aj3lzy32k4rd5m1iv5g-cuda_cudart-12.2.140-dev;/nix/store/6wrzb2nldjw8rm9q2yvlwk53wb2hl2dn-cuda_cccl-12.2.140-dev;/nix/store/677gn3v8lga776iv3ncqpw94l2f3xvq8-cuda_nvcc-12.2.140-dev
Call Stack (most recent call first):
  /nix/store/mbw6qprvn80p8k7z3lq44hnz6b332xf6-cmake-3.28.3/share/cmake-3.28/Modules/CMakeDetermineCUDACompiler.cmake:89 (cmake_cuda_find_toolkit)
  CMakeLists.txt:17 (project)

[0m
-- Configuring incomplete, errors occurred!
make[2]: *** [devices/CMakeFiles/OpenImageDenoise_device_cuda.dir/build.make:92: devices/cuda/stamp/OpenImageDenoise_device_cuda-configure] Error 1
make[1]: *** [CMakeFiles/Makefile2:316: devices/CMakeFiles/OpenImageDenoise_device_cuda.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 74%] [32m[1mLinking CXX shared library ../libOpenImageDenoise.so[0m
[ 74%] Built target OpenImageDenoise
[ 77%] [32mBuilding CXX object devices/cpu/CMakeFiles/OpenImageDenoise_device_cpu.dir/cpu_engine.cpp.o[0m
[ 77%] [32mBuilding CXX object devices/cpu/CMakeFiles/OpenImageDenoise_device_cpu.dir/cpu_device.cpp.o[0m
[ 77%] [32mBuilding CXX object devices/cpu/CMakeFiles/OpenImageDenoise_device_cpu.dir/cpu_common.cpp.o[0m
[ 78%] [32mBuilding CXX object devices/cpu/CMakeFiles/OpenImageDenoise_device_cpu.dir/cpu_pool.cpp.o[0m
[ 79%] [32mBuilding CXX object devices/cpu/CMakeFiles/OpenImageDenoise_device_cpu.dir/cpu_image_copy.cpp.o[0m
[ 80%] [32mBuilding CXX object devices/cpu/CMakeFiles/OpenImageDenoise_device_cpu.dir/cpu_autoexposure.cpp.o[0m
[ 82%] [32mBuilding CXX object devices/cpu/CMakeFiles/OpenImageDenoise_device_cpu.dir/cpu_output_process.cpp.o[0m
[ 82%] [32mBuilding CXX object devices/cpu/CMakeFiles/OpenImageDenoise_device_cpu.dir/cpu_upsample.cpp.o[0m
[ 82%] [32mBuilding CXX object devices/cpu/CMakeFiles/OpenImageDenoise_device_cpu.dir/cpu_input_process.cpp.o[0m
[ 83%] [32mBuilding CXX object devices/cpu/CMakeFiles/OpenImageDenoise_device_cpu.dir/cpu_conv.cpp.o[0m
[ 84%] [32mBuilding CXX object devices/cpu/CMakeFiles/OpenImageDenoise_device_cpu.dir/tasking.cpp.o[0m
[ 85%] [32mBuilding CXX object devices/cpu/CMakeFiles/OpenImageDenoise_device_cpu.dir/cpu_module.cpp.o[0m
[ 86%] [32m[1mLinking CXX shared library ../../libOpenImageDenoise_device_cpu.so[0m
[ 86%] Built target OpenImageDenoise_device_cpu
make: *** [Makefile:156: all] Error 2
```
