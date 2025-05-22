From: "AchmadFathoni" <AchmadFathoni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gpt4all-cuda
Date: Thu, 22 May 2025 08:39:39 +0000
Message-ID: <409674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409674
X-GitHub-Login: AchmadFathoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. Use cd2812de55cf87df88a9e09bf3be1ce63d50c1a6
2. Build gpt4all-cuda

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Sourcing setup-cuda-hook
Sourcing auto-add-driver-runpath-hook
Using autoAddDriverRunpath
Sourcing fix-elf-files.sh
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/647mah1yhmqzawzjapd7cnx62wy2yc4l-source
source root is source/gpt4all-chat
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/1xsx4f9kwwa8m63gwha78hdiglzzc68d-embedding-local.patch
patching file CMakeLists.txt
Hunk #1 succeeded at 197 (offset 77 lines).
Hunk #2 succeeded at 212 with fuzz 2 (offset 77 lines).
Hunk #3 succeeded at 551 with fuzz 2 (offset 201 lines).
patching file src/embllm.cpp
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Executing setupCUDAToolkitCompilers
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/709bmsrqklb8mqwb6s3g3sywp1mzdlwx-gpt4all-3.9.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/709bmsrqklb8mqwb6s3g3sywp1mzdlwx-gpt4all-3.9.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/709bmsrqklb8mqwb6s3g3sywp1mzdlwx-gpt4all-3.9.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/709bmsrqklb8mqwb6s3g3sywp1mzdlwx-gpt4all-3.9.0/share/doc/gpt4all -DCMAKE_INSTALL_INFODIR=/nix/store/709bmsrqklb8mqwb6s3g3sywp1mzdlwx-gpt4all-3.9.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/709bmsrqklb8mqwb6s3g3sywp1mzdlwx-gpt4all-3.9.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/709bmsrqklb8mqwb6s3g3sywp1mzdlwx-gpt4all-3.9.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/709bmsrqklb8mqwb6s3g3sywp1mzdlwx-gpt4all-3.9.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/709bmsrqklb8mqwb6s3g3sywp1mzdlwx-gpt4all-3.9.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/709bmsrqklb8mqwb6s3g3sywp1mzdlwx-gpt4all-3.9.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/0fsnicvfpf55nkza12cjnad0w84d6ba7-gcc-wrapper-14.2.1.20250322/bin/strip -DCMAKE_RANLIB=/nix/store/0fsnicvfpf55nkza12cjnad0w84d6ba7-gcc-wrapper-14.2.1.20250322/bin/ranlib -DCMAKE_AR=/nix/store/0fsnicvfpf55nkza12cjnad0w84d6ba7-gcc-wrapper-14.2.1.20250322/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/709bmsrqklb8mqwb6s3g3sywp1mzdlwx-gpt4all-3.9.0 -DKOMPUTE_OPT_USE_BUILT_IN_VULKAN_HEADER:BOOL=FALSE -DKOMPUTE_OPT_DISABLE_VULKAN_VERSION_CHECK:BOOL=TRUE -DKOMPUTE_OPT_USE_BUILT_IN_FMT:BOOL=FALSE -DLLMODEL_KOMPUTE:BOOL=FALSE -DQT_OPTIONAL_TOOLS_PATH=/nix/store/sfy6x5aw5azrzxb28fy29qbmd4jmxpw0-qttools-6.9.0 -DQT_OPTIONAL_TOOLS_PATH=/nix/store/sfy6x5aw5azrzxb28fy29qbmd4jmxpw0-qttools-6.9.0 -DCUDAToolkit_INCLUDE_DIR=/nix/store/1z4g4k3x0z1qv2ri3xphimj29gqb8s1z-libcublas-12.8.4.1-dev/include\;/nix/store/w297k2ypjl8nn41c64znk8qyqlp0fh4i-cuda_cccl-12.8.90-dev/include\;/nix/store/9ppcnarvmha6920vwpdw6i2gbknw0c58-cuda_nvcc-12.8.93/include\;/nix/store/hryg5kml4iviblcsr2q1hqp052rryfav-cuda_cudart-12.8.90-dev/include -DCUDAToolkit_ROOT=/nix/store/0nsf7sc29b8yk6jwjbzf5zkm9y8642i3-cuda_nvcc-12.8.93-static\;/nix/store/1z4g4k3x0z1qv2ri3xphimj29gqb8s1z-libcublas-12.8.4.1-dev\;/nix/store/w297k2ypjl8nn41c64znk8qyqlp0fh4i-cuda_cccl-12.8.90-dev\;/nix/store/9ppcnarvmha6920vwpdw6i2gbknw0c58-cuda_nvcc-12.8.93\;/nix/store/b8nh0dl2fs7mcsyf7wsjixvz72xs0pal-cuda_cudart-12.8.90-stubs\;/nix/store/r6qxafz7i6knx3gf6c58hicvkfxgl0cy-libcublas-12.8.4.1-static\;/nix/store/zyn282hrvzgv5f06dfrdfsxsi8ck0yv6-cuda_cccl-12.8.90\;/nix/store/xhisbgnl0wl2h7vibp4nrh9d9djk57l8-cuda_cudart-12.8.90\;/nix/store/hryg5kml4iviblcsr2q1hqp052rryfav-cuda_cudart-12.8.90-dev\;/nix/store/p48cy2am0vki3mxhx91vdypc5965kmzb-cuda_cudart-12.8.90-static\;/nix/store/c09kb6c7wzgxld2n8zbx13h2aksxamxw-libcublas-12.8.4.1-lib\;/nix/store/1rrh8cpncjkiaj3pkkzmzpn2k8aj0kl5-libcublas-12.8.4.1\;/nix/store/6pp8yz6bpd5macfskggls294p0dvril3-cuda_cudart-12.8.90-lib -DCUDA_HOST_COMPILER=/nix/store/9vp3qs9kflfy2mpaji3f1yx9a58dcifq-gcc-wrapper-14.2.1.20250322/bin/c++ -DCMAKE_CUDA_HOST_COMPILER=/nix/store/9vp3qs9kflfy2mpaji3f1yx9a58dcifq-gcc-wrapper-14.2.1.20250322/bin/c++ -DPROTOC_EXE=/nix/store/88ma4lbybcpdg0z8745nw9mvj5anb7mq-protobuf-30.2/bin/protoc -DProtobuf_PROTOC_EXE=/nix/store/88ma4lbybcpdg0z8745nw9mvj5anb7mq-protobuf-30.2/bin/protoc -DProtobuf_PROTOC_EXECUTABLE=/nix/store/88ma4lbybcpdg0z8745nw9mvj5anb7mq-protobuf-30.2/bin/protoc
-- The CXX compiler identification is GNU 14.2.1
-- The C compiler identification is GNU 14.2.1
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/0fsnicvfpf55nkza12cjnad0w84d6ba7-gcc-wrapper-14.2.1.20250322/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/0fsnicvfpf55nkza12cjnad0w84d6ba7-gcc-wrapper-14.2.1.20250322/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Checking for __cpp_lib_optional >= 202110L
-- Checking for __cpp_lib_optional >= 202110L - pass
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Performing Test HAVE_STDATOMIC
-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE
-- Found OpenGL: /nix/store/z88avybj8n2svi9wv1hl937k2k3mbc2d-libglvnd-1.7.0/lib/libOpenGL.so
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/68z67micavkw4l1swqdcias3n0a6r06q-vulkan-headers-1.4.313.0/include
-- qmake binary: QMAKE_EXECUTABLE-NOTFOUND
-- Qt 6 root directory: /nix/store/8qs879yx84gng0yljdybwi4fbbgg3dyy-qtbase-6.9.0
-- {fmt} version: 11.0.2
-- Build type: Release
-- Interprocedural optimization support detected
-- CMAKE_SYSTEM_PROCESSOR: x86_64
-- Using CUDA architectures: 52;61;70;75
-- Looking for a CUDA compiler
-- Looking for a CUDA compiler - /nix/store/9ppcnarvmha6920vwpdw6i2gbknw0c58-cuda_nvcc-12.8.93/bin/nvcc
-- Looking for a CUDA host compiler - /nix/store/9vp3qs9kflfy2mpaji3f1yx9a58dcifq-gcc-wrapper-14.2.1.20250322/bin/c++
-- The CUDA compiler identification is NVIDIA 12.8.93 with host compiler GNU 14.2.1
-- Detecting CUDA compiler ABI info
-- Detecting CUDA compiler ABI info - done
-- Check for working CUDA compiler: /nix/store/9ppcnarvmha6920vwpdw6i2gbknw0c58-cuda_nvcc-12.8.93/bin/nvcc - skipped
-- Detecting CUDA compile features
-- Detecting CUDA compile features - done
-- Configuring ggml implementation target llama-mainline-cpu in /build/source/gpt4all-backend/deps/llama.cpp-mainline
-- x86 detected
-- Configuring model implementation target llamamodel-mainline-cpu
-- Configuring ggml implementation target llama-mainline-cpu-avxonly in /build/source/gpt4all-backend/deps/llama.cpp-mainline
-- x86 detected
-- Configuring model implementation target llamamodel-mainline-cpu-avxonly
-- Configuring ggml implementation target llama-mainline-cuda in /build/source/gpt4all-backend/deps/llama.cpp-mainline
-- Found CUDAToolkit: /nix/store/9ppcnarvmha6920vwpdw6i2gbknw0c58-cuda_nvcc-12.8.93/include;/nix/store/1z4g4k3x0z1qv2ri3xphimj29gqb8s1z-libcublas-12.8.4.1-dev/include (found version "12.8.93")
[0m-- CUDA host compiler is GNU 14.2.1[0m
-- x86 detected
-- Configuring model implementation target llamamodel-mainline-cuda
-- Configuring ggml implementation target llama-mainline-cuda-avxonly in /build/source/gpt4all-backend/deps/llama.cpp-mainline
[0m-- CUDA host compiler is GNU 14.2.1[0m
-- x86 detected
-- Configuring model implementation target llamamodel-mainline-cuda-avxonly
[33mCMake Warning (dev) at /nix/store/8qs879yx84gng0yljdybwi4fbbgg3dyy-qtbase-6.9.0/lib/cmake/Qt6Core/Qt6CoreMacros.cmake:3392 (message):
  Qt policy QTP0001 is not set: ':/qt/qml/' is the default resource prefix
  for QML modules.  Check https://doc.qt.io/qt-6/qt-cmake-policy-qtp0001.html
  for policy details.  Use the qt_policy command to set the policy and
  suppress this warning.

Call Stack (most recent call first):
  /nix/store/smz7rlw4r4p5bqngzkb1svqb3m5gvc2w-qtdeclarative-6.9.0/lib/cmake/Qt6Qml/Qt6QmlMacros.cmake:719 (__qt_internal_setup_policy)
  /nix/store/smz7rlw4r4p5bqngzkb1svqb3m5gvc2w-qtdeclarative-6.9.0/lib/cmake/Qt6Qml/Qt6QmlMacros.cmake:1252 (qt6_add_qml_module)
  CMakeLists.txt:261 (qt_add_qml_module)
This warning is for project developers.  Use -Wno-dev to suppress it.
[0m
[33mCMake Warning at /nix/store/smz7rlw4r4p5bqngzkb1svqb3m5gvc2w-qtdeclarative-6.9.0/lib/cmake/Qt6Qml/Qt6QmlMacros.cmake:4236 (message):
  The qml plugin 'qtgraphicaleffectsplugin' is a dependency of 'chat', but
  the link target it defines (Qt6::qtgraphicaleffectsplugin) does not exist
  in the current scope.  The plugin will not be linked.
Call Stack (most recent call first):
  /nix/store/8qs879yx84gng0yljdybwi4fbbgg3dyy-qtbase-6.9.0/lib/cmake/Qt6Core/Qt6CoreMacros.cmake:738 (qt6_import_qml_plugins)
  /nix/store/8qs879yx84gng0yljdybwi4fbbgg3dyy-qtbase-6.9.0/lib/cmake/Qt6Core/Qt6CoreMacros.cmake:738 (cmake_language)
  /nix/store/8qs879yx84gng0yljdybwi4fbbgg3dyy-qtbase-6.9.0/lib/cmake/Qt6Core/Qt6CoreMacros.cmake:816 (_qt_internal_finalize_executable)
  /nix/store/8qs879yx84gng0yljdybwi4fbbgg3dyy-qtbase-6.9.0/lib/cmake/Qt6Core/Qt6CoreMacros.cmake:785:EVAL:1 (qt6_finalize_target)
  CMakeLists.txt:DEFERRED

[0m
[33mCMake Warning at /nix/store/smz7rlw4r4p5bqngzkb1svqb3m5gvc2w-qtdeclarative-6.9.0/lib/cmake/Qt6Qml/Qt6QmlMacros.cmake:4236 (message):
  The qml plugin 'qtgraphicaleffectsprivateplugin' is a dependency of 'chat',
  but the link target it defines (Qt6::qtgraphicaleffectsprivate) does not
  exist in the current scope.  The plugin will not be linked.
Call Stack (most recent call first):
  /nix/store/8qs879yx84gng0yljdybwi4fbbgg3dyy-qtbase-6.9.0/lib/cmake/Qt6Core/Qt6CoreMacros.cmake:738 (qt6_import_qml_plugins)
  /nix/store/8qs879yx84gng0yljdybwi4fbbgg3dyy-qtbase-6.9.0/lib/cmake/Qt6Core/Qt6CoreMacros.cmake:738 (cmake_language)
  /nix/store/8qs879yx84gng0yljdybwi4fbbgg3dyy-qtbase-6.9.0/lib/cmake/Qt6Core/Qt6CoreMacros.cmake:816 (_qt_internal_finalize_executable)
  /nix/store/8qs879yx84gng0yljdybwi4fbbgg3dyy-qtbase-6.9.0/lib/cmake/Qt6Core/Qt6CoreMacros.cmake:785:EVAL:1 (qt6_finalize_target)
  CMakeLists.txt:DEFERRED

[0m
-- Configuring done (9.7s)
-- Generating done (0.1s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025
    CUDAToolkit_INCLUDE_DIR
    CUDA_HOST_COMPILER
    KOMPUTE_OPT_DISABLE_VULKAN_VERSION_CHECK
    KOMPUTE_OPT_USE_BUILT_IN_FMT
    KOMPUTE_OPT_USE_BUILT_IN_VULKAN_HEADER
    PROTOC_EXE
    Protobuf_PROTOC_EXE
    Protobuf_PROTOC_EXECUTABLE

[0m
-- Build files have been written to: /build/source/gpt4all-chat/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j20 SHELL=/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash
[  0%] Built target QXlsx_autogen_timestamp_deps
[  0%] Built target duckx_autogen_timestamp_deps
[  0%] Built target fmt_autogen_timestamp_deps
[  0%] [34m[1mCopying chat qml resources into build dir[0m
[  0%] [34m[1mGenerating gpt4all_en_US.qm[0m
[  1%] [34m[1mGenerating gpt4all_zh_TW.qm[0m
[  1%] Built target ggml-mainline-cuda-avxonly_autogen_timestamp_deps
[  1%] [34m[1mGenerating gpt4all_pt_BR.qm[0m
[  1%] [34m[1mGenerating gpt4all_zh_CN.qm[0m
[  1%] [34m[1mGenerating gpt4all_es_MX.qm[0m
[  1%] [34m[1mGenerating gpt4all_ro_RO.qm[0m
[  2%] [34m[1mRunning qmlimportscanner for chat[0m
[  3%] [34m[1mGenerating gpt4all_it_IT.qm[0m
[  3%] Built target ggml-mainline-cpu_autogen_timestamp_deps
[  3%] [34m[1mCopying chat qml sources into build dir[0m
[  3%] Built target llmodel_autogen_timestamp_deps
[  3%] Built target SingleApplication_autogen_timestamp_deps
[  3%] Built target ggml-mainline-cuda_autogen_timestamp_deps
[  3%] Built target ggml-mainline-cpu-avxonly_autogen_timestamp_deps
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switchedDetected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
 to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
[  4%] [34m[1mAutomatic MOC for target QXlsx[0m
[  4%] Built target chat_copy_res
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/gpt4all-chat/build/gpt4all_pt_BR.qm'...
[  4%] [34m[1mAutomatic MOC for target fmt[0m
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Updating '/build/source/gpt4all-chat/build/gpt4all_en_US.qm'...
    Generated 5 translation(s) (4 finished and 1 unfinished)
    Ignored 531 untranslated source text(s)
Updating '/build/source/gpt4all-chat/build/gpt4all_zh_TW.qm'...
    Generated 465 translation(s) (381 finished and 84 unfinished)
    Ignored 71 untranslated source text(s)
    Generated 485 translation(s) (381 finished and 104 unfinished)
    Ignored 51 untranslated source text(s)
[  4%] [34m[1mAutomatic MOC for target duckx[0m
[  4%] [34m[1mAutomatic MOC for target ggml-mainline-cuda-avxonly[0m
Updating '/build/source/gpt4all-chat/build/gpt4all_zh_CN.qm'...
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
    Generated 467 translation(s) (382 finished and 85 unfinished)
    Ignored 70 untranslated source text(s)
[  5%] [34m[1mAutomatic MOC for target ggml-mainline-cpu[0m
[  5%] [34m[1mAutomatic MOC for target ggml-mainline-cuda[0m
Updating '/build/source/gpt4all-chat/build/gpt4all_it_IT.qm'...
Updating '/build/source/gpt4all-chat/build/gpt4all_es_MX.qm'...
Warning: dropping duplicate messages in '/build/source/gpt4all-chat/build/gpt4all_ro_RO.qm':

* Context: AddHFModelView
* Source: ERROR: $API_KEY is empty.
* Line in .ts file: 481
* Duplicate at line: 501

Updating '/build/source/gpt4all-chat/build/gpt4all_ro_RO.qm'...
    Generated 478 translation(s) (381 finished and 97 unfinished)
    Ignored 58 untranslated source text(s)
[  5%] [34m[1mAutomatic MOC for target SingleApplication[0m
    Generated 536 translation(s) (536 finished and 0 unfinished)
[  5%] [34m[1mAutomatic MOC for target ggml-mainline-cpu-avxonly[0m
[  6%] Built target chat_copy_qml
[  6%] [34m[1mAutomatic MOC for target llmodel[0m
    Generated 534 translation(s) (534 finished and 0 unfinished)
[  6%] Built target gpt4all_lrelease
[  6%] Built target fmt_autogen
[  6%] Built target duckx_autogen
[  6%] Built target ggml-mainline-cuda_autogen
[  6%] Built target ggml-mainline-cpu_autogen
[  6%] Built target ggml-mainline-cpu-avxonly_autogen
[  6%] Built target llmodel_autogen
[  6%] [32mBuilding CXX object deps/fmt/CMakeFiles/fmt.dir/src/format.cc.o[0m
[  7%] [32mBuilding CXX object deps/fmt/CMakeFiles/fmt.dir/src/os.cc.o[0m
[  7%] [32mBuilding CXX object deps/fmt/CMakeFiles/fmt.dir/fmt_autogen/mocs_compilation.cpp.o[0m
[  7%] Built target ggml-mainline-cuda-avxonly_autogen
[  7%] [32mBuilding C object deps/DuckX/CMakeFiles/duckx.dir/thirdparty/zip/zip.c.o[0m
[  7%] [32mBuilding CXX object deps/DuckX/CMakeFiles/duckx.dir/src/duckx.cpp.o[0m
[  8%] [32mBuilding CXX object llmodel/CMakeFiles/ggml-mainline-cpu.dir/ggml-mainline-cpu_autogen/mocs_compilation.cpp.o[0m
[  8%] [32mBuilding C object llmodel/CMakeFiles/ggml-mainline-cpu.dir/deps/llama.cpp-mainline/ggml/src/ggml.c.o[0m
[  8%] [32mBuilding C object llmodel/CMakeFiles/ggml-mainline-cpu.dir/deps/llama.cpp-mainline/ggml/src/ggml-alloc.c.o[0m
[ 10%] [32mBuilding C object llmodel/CMakeFiles/ggml-mainline-cpu.dir/deps/llama.cpp-mainline/ggml/src/ggml-backend.c.o[0m
[ 10%] [32mBuilding CXX object deps/DuckX/CMakeFiles/duckx.dir/duckx_autogen/mocs_compilation.cpp.o[0m
[ 10%] [32mBuilding C object llmodel/CMakeFiles/ggml-mainline-cpu.dir/deps/llama.cpp-mainline/ggml/src/ggml-quants.c.o[0m
[ 10%] [32mBuilding CXX object llmodel/CMakeFiles/ggml-mainline-cpu.dir/deps/llama.cpp-mainline/ggml/src/llamafile/sgemm.cpp.o[0m
[ 10%] [32mBuilding CXX object llmodel/CMakeFiles/ggml-mainline-cpu-avxonly.dir/ggml-mainline-cpu-avxonly_autogen/mocs_compilation.cpp.o[0m
[ 10%] [32mBuilding C object llmodel/CMakeFiles/ggml-mainline-cpu.dir/deps/llama.cpp-mainline/ggml/src/ggml-aarch64.c.o[0m
[ 10%] [32mBuilding CXX object llmodel/CMakeFiles/llmodel.dir/llmodel_autogen/mocs_compilation.cpp.o[0m
[ 11%] [32mBuilding CXX object llmodel/CMakeFiles/ggml-mainline-cuda.dir/ggml-mainline-cuda_autogen/mocs_compilation.cpp.o[0m
[ 11%] [32mBuilding C object llmodel/CMakeFiles/ggml-mainline-cpu-avxonly.dir/deps/llama.cpp-mainline/ggml/src/ggml.c.o[0m
[ 12%] [32mBuilding CXX object llmodel/CMakeFiles/ggml-mainline-cuda-avxonly.dir/ggml-mainline-cuda-avxonly_autogen/mocs_compilation.cpp.o[0m
[ 12%] [32mBuilding C object llmodel/CMakeFiles/ggml-mainline-cuda-avxonly.dir/deps/llama.cpp-mainline/ggml/src/ggml.c.o[0m
[ 12%] [32mBuilding C object llmodel/CMakeFiles/ggml-mainline-cpu-avxonly.dir/deps/llama.cpp-mainline/ggml/src/ggml-alloc.c.o[0m
[ 12%] [32mBuilding C object llmodel/CMakeFiles/ggml-mainline-cuda.dir/deps/llama.cpp-mainline/ggml/src/ggml.c.o[0m
[ 12%] [32mBuilding CXX object llmodel/CMakeFiles/llmodel.dir/src/dlhandle.cpp.o[0m
[ 12%] [32mBuilding C object llmodel/CMakeFiles/ggml-mainline-cuda.dir/deps/llama.cpp-mainline/ggml/src/ggml-alloc.c.o[0m
[ 12%] [32mBuilding CXX object llmodel/CMakeFiles/llmodel.dir/src/llmodel.cpp.o[0m
[ 12%] Built target chat_qmlimportscan
[ 12%] [32mBuilding C object llmodel/CMakeFiles/ggml-mainline-cuda-avxonly.dir/deps/llama.cpp-mainline/ggml/src/ggml-alloc.c.o[0m
[ 13%] [32mBuilding C object llmodel/CMakeFiles/ggml-mainline-cpu-avxonly.dir/deps/llama.cpp-mainline/ggml/src/ggml-backend.c.o[0m
[ 14%] [32mBuilding C object llmodel/CMakeFiles/ggml-mainline-cuda-avxonly.dir/deps/llama.cpp-mainline/ggml/src/ggml-backend.c.o[0m
[ 14%] [32mBuilding C object llmodel/CMakeFiles/ggml-mainline-cuda-avxonly.dir/deps/llama.cpp-mainline/ggml/src/ggml-quants.c.o[0m
[ 14%] [32mBuilding CUDA object llmodel/CMakeFiles/ggml-mainline-cuda-avxonly.dir/deps/llama.cpp-mainline/ggml/src/ggml-cuda/acc.cu.o[0m
nvcc warning : Support for offline compilation for architectures prior to '<compute/sm/lto>_75' will be removed in a future release (Use -Wno-deprecated-gpu-targets to suppress warning).
[ 14%] Built target SingleApplication_autogen
[ 15%] [32mBuilding CXX object llmodel/CMakeFiles/llmodel.dir/src/llmodel_c.cpp.o[0m
[ 15%] Built target QXlsx_autogen
[ 16%] [32mBuilding C object llmodel/CMakeFiles/ggml-mainline-cuda.dir/deps/llama.cpp-mainline/ggml/src/ggml-backend.c.o[0m
[ 16%] [32mBuilding C object llmodel/CMakeFiles/ggml-mainline-cuda.dir/deps/llama.cpp-mainline/ggml/src/ggml-quants.c.o[0m
[ 16%] [32mBuilding CXX object llmodel/CMakeFiles/llmodel.dir/src/llmodel_shared.cpp.o[0m
[ 16%] [32mBuilding C object llmodel/CMakeFiles/ggml-mainline-cpu-avxonly.dir/deps/llama.cpp-mainline/ggml/src/ggml-quants.c.o[0m
[ 16%] [32mBuilding CUDA object llmodel/CMakeFiles/ggml-mainline-cuda-avxonly.dir/deps/llama.cpp-mainline/ggml/src/ggml-cuda/arange.cu.o[0m
nvcc warning : Support for offline compilation for architectures prior to '<compute/sm/lto>_75' will be removed in a future release (Use -Wno-deprecated-gpu-targets to suppress warning).
[ 16%] [32mBuilding CXX object deps/SingleApplication/CMakeFiles/SingleApplication.dir/SingleApplication_autogen/mocs_compilation.cpp.o[0m
[ 16%] [32mBuilding CXX object llmodel/CMakeFiles/ggml-mainline-cpu-avxonly.dir/deps/llama.cpp-mainline/ggml/src/llamafile/sgemm.cpp.o[0m
[ 17%] [32mBuilding C object llmodel/CMakeFiles/ggml-mainline-cpu-avxonly.dir/deps/llama.cpp-mainline/ggml/src/ggml-aarch64.c.o[0m
[ 18%] [32mBuilding CXX object deps/SingleApplication/CMakeFiles/SingleApplication.dir/singleapplication.cpp.o[0m
[ 18%] [32mBuilding CUDA object llmodel/CMakeFiles/ggml-mainline-cuda.dir/deps/llama.cpp-mainline/ggml/src/ggml-cuda/acc.cu.o[0m
nvcc warning : Support for offline compilation for architectures prior to '<compute/sm/lto>_75' will be removed in a future release (Use -Wno-deprecated-gpu-targets to suppress warning).
[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/type_traits(1610)[0m: [01;31merror[0m: "[01m__is_nothrow_new_constructible[0m" is not a function or static data member
      constexpr bool __is_nothrow_new_constructible
                     ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/type_traits(1610)[0m: [01;31merror[0m: "constexpr" is not valid here
      constexpr bool __is_nothrow_new_constructible
      ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/new_allocator.h(190)[0m: [01;31merror[0m: identifier "[01m__is_nothrow_new_constructible[0m" is undefined
   noexcept(__is_nothrow_new_constructible<_Up, _Args...>)
            ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/new_allocator.h(190)[0m: [01;31merror[0m: type name is not allowed
   noexcept(__is_nothrow_new_constructible<_Up, _Args...>)
                                           ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/new_allocator.h(190)[0m: [01;31merror[0m: expected a ")"
   noexcept(__is_nothrow_new_constructible<_Up, _Args...>)
                                              ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(107)[0m: [01;31merror[0m: variable template [01m"std::__allocator_traits_base::__has_construct_impl"[0m is not a valid class member template
        static constexpr bool __has_construct_impl = false;
                              ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(110)[0m: [01;31merror[0m: __has_construct_impl is not a template
        __has_construct_impl<_Alloc, _Tp,
        ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(110)[0m: [01;31merror[0m: variable template [01m"std::__allocator_traits_base::_Args"[0m is not a valid class member template
        __has_construct_impl<_Alloc, _Tp,
        ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(115)[0m: [01;31merror[0m: variable template [01m"std::__allocator_traits_base::__has_construct"[0m is not a valid class member template
        static constexpr bool __has_construct
                              ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(116)[0m: [01;31merror[0m: variable template [01m"std::__allocator_traits_base::_Tp"[0m is not a valid class member template
   = __has_construct_impl<_Alloc, _Tp, void, _Args...>;
                                  ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(116)[0m: [01;31merror[0m: a constexpr static data member declaration requires an in-class initializer
   = __has_construct_impl<_Alloc, _Tp, void, _Args...>;
                                     ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(116)[0m: [01;31merror[0m: expected an identifier
   = __has_construct_impl<_Alloc, _Tp, void, _Args...>;
                                       ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(116)[0m: [01;31merror[0m: variable template [01m"std::__allocator_traits_base::<error>"[0m is not a valid class member template
   = __has_construct_impl<_Alloc, _Tp, void, _Args...>;
                                       ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(116)[0m: [01;31merror[0m: a constexpr static data member declaration requires an in-class initializer
   = __has_construct_impl<_Alloc, _Tp, void, _Args...>;
                                           ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(116)[0m: [01;31merror[0m: variable template [01m"std::__allocator_traits_base::_Args"[0m is not a valid class member template
   = __has_construct_impl<_Alloc, _Tp, void, _Args...>;
                                             ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(116)[0m: [01;31merror[0m: a constexpr static data member declaration requires an in-class initializer
   = __has_construct_impl<_Alloc, _Tp, void, _Args...>;
                                                  ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(116)[0m: [01;31merror[0m: expected a ";"
   = __has_construct_impl<_Alloc, _Tp, void, _Args...>;
                                                  ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(121)[0m: [01;31merror[0m: variable template [01m"std::__allocator_traits_base::__has_new_expr"[0m is not a valid class member template
        static constexpr bool __has_new_expr = false;
                              ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(124)[0m: [01;31merror[0m: __has_new_expr is not a template
        __has_new_expr<_Tp, __void_t<__new_expr_t<_Tp, _Args...>>, _Args...>
        ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(124)[0m: [01;31merror[0m: variable template [01m"std::__allocator_traits_base::_Args"[0m is not a valid class member template
        __has_new_expr<_Tp, __void_t<__new_expr_t<_Tp, _Args...>>, _Args...>
        ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(127)[0m: [01;31merror[0m: variable template [01m"std::__allocator_traits_base::__can_construct"[0m is not a valid class member template
        static constexpr bool __can_construct
                              ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(128)[0m: [01;31merror[0m: variable template [01m"std::__allocator_traits_base::_Tp"[0m is not a valid class member template
   = __has_construct<_Alloc, _Tp, _Args...>
                             ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(128)[0m: [01;31merror[0m: a constexpr static data member declaration requires an in-class initializer
   = __has_construct<_Alloc, _Tp, _Args...>
                                ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(128)[0m: [01;31merror[0m: variable template [01m"std::__allocator_traits_base::_Args"[0m is not a valid class member template
   = __has_construct<_Alloc, _Tp, _Args...>
                                  ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(128)[0m: [01;31merror[0m: a constexpr static data member declaration requires an in-class initializer
   = __has_construct<_Alloc, _Tp, _Args...>
                                       ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(128)[0m: [01;31merror[0m: expected a ";"
   = __has_construct<_Alloc, _Tp, _Args...>
                                       ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(377)[0m: [01;31merror[0m: identifier "[01m__can_construct[0m" is undefined
   __enable_if_t<__can_construct<_Alloc, _Tp, _Args...>>
                 ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(377)[0m: [01;31merror[0m: type name is not allowed
   __enable_if_t<__can_construct<_Alloc, _Tp, _Args...>>
                                 ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(377)[0m: [01;31merror[0m: too many arguments for alias template [01m"std::__enable_if_t"[0m
   __enable_if_t<__can_construct<_Alloc, _Tp, _Args...>>
                                              ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(377)[0m: [01;31merror[0m: expected an identifier
   __enable_if_t<__can_construct<_Alloc, _Tp, _Args...>>
                                                      ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(439)[0m: [01;31merror[0m: identifier "[01m__has_construct[0m" is undefined
   __enable_if_t<__has_construct<_Alloc, _Tp, _Args...>, bool>
                 ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(439)[0m: [01;31merror[0m: type name is not allowed
   __enable_if_t<__has_construct<_Alloc, _Tp, _Args...>, bool>
                                 ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(439)[0m: [01;31merror[0m: too many arguments for alias template [01m"std::__enable_if_t"[0m
   __enable_if_t<__has_construct<_Alloc, _Tp, _Args...>, bool>
                                              ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(439)[0m: [01;31merror[0m: expected an identifier
   __enable_if_t<__has_construct<_Alloc, _Tp, _Args...>, bool>
                                                       ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(439)[0m: [01;31merror[0m: variable template [01m"std::allocator_traits<_Alloc>::<error>"[0m is not a valid class member template
   __enable_if_t<__has_construct<_Alloc, _Tp, _Args...>, bool>
                                                       ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(439)[0m: [01;31merror[0m: a constexpr static data member declaration requires an in-class initializer
   __enable_if_t<__has_construct<_Alloc, _Tp, _Args...>, bool>
                                                       ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(439)[0m: [01;31merror[0m: expected an identifier
   __enable_if_t<__has_construct<_Alloc, _Tp, _Args...>, bool>
                                                         ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(441)[0m: [01;31merror[0m: expected a ";"
   { return noexcept(__a->construct(__p, std::declval<_Args>()...)); }
   ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(445)[0m: [01;31merror[0m: identifier "[01m__has_construct[0m" is undefined
   __enable_if_t<!__has_construct<_Alloc, _Tp, _Args...>, bool>
                  ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(445)[0m: [01;31merror[0m: type name is not allowed
   __enable_if_t<!__has_construct<_Alloc, _Tp, _Args...>, bool>
                                  ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(445)[0m: [01;31merror[0m: too many arguments for alias template [01m"std::__enable_if_t"[0m
   __enable_if_t<!__has_construct<_Alloc, _Tp, _Args...>, bool>
                                               ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(445)[0m: [01;31merror[0m: expected an identifier
   __enable_if_t<!__has_construct<_Alloc, _Tp, _Args...>, bool>
                                                        ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(445)[0m: [01;31merror[0m: variable template [01m"std::allocator_traits<_Alloc>::<error>"[0m is not a valid class member template
   __enable_if_t<!__has_construct<_Alloc, _Tp, _Args...>, bool>
                                                        ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(445)[0m: [01;31merror[0m: a constexpr static data member declaration requires an in-class initializer
   __enable_if_t<!__has_construct<_Alloc, _Tp, _Args...>, bool>
                                                        ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(445)[0m: [01;31merror[0m: expected an identifier
   __enable_if_t<!__has_construct<_Alloc, _Tp, _Args...>, bool>
                                                          ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(447)[0m: [01;31merror[0m: expected a ";"
   { return __is_nothrow_new_constructible<_Tp, _Args...>; }
   ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(705)[0m: [01;31merror[0m: identifier "[01m__is_nothrow_new_constructible[0m" is undefined
   noexcept(__is_nothrow_new_constructible<_Up, _Args...>)
            ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(705)[0m: [01;31merror[0m: type name is not allowed
   noexcept(__is_nothrow_new_constructible<_Up, _Args...>)
                                           ^

[01m[0m[01m/nix/store/j6279v7hdrhccbdsfs79zw55jx67rzwd-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/alloc_traits.h(705)[0m: [01;31merror[0m: expected a ")"
   noexcept(__is_nothrow_new_constructible<_Up, _Args...>)
                                              ^
```
### Additional context

I use CUDA 12.8, does it support gcc14?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.29, NixOS, 25.05 (Warbler), 25.05.20250521.cd2812d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/4kbgcrj2lq7xhsii0gsyn401669bfm71-source`

### Notify maintainers

@titaniumtown

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/409674
