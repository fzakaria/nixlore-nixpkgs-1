From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Mon, 09 Jun 2025 13:33:14 +0000
Message-ID: <413255.c2955811002@nixpkgs.nixlore.dev>
In-Reply-To: <413255@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#issuecomment-2955811002
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as a comment. I'm running on a apple silicon linux with 16k pages and I get an error when building this PR about a jemalloc pagesize mismatch:
```
[2626/6715] Linking CXX executable EmitterTests/Emitter_SVE_Tests
FAILED: EmitterTests/Emitter_SVE_Tests FEXCore/unittests/Emitter/Emitter_SVE_Tests-b12d07c_tests.cmake /build/source/build/FEXCore/unittests/Emitter/Emitter_SVE_Tests-b12d07c_tests.cmake 
: && /nix/store/vp6zgsnwkqjn89lgdkizr2vpxp6zvv9m-clang-wrapper-19.1.7/bin/clang++ -O3 -DNDEBUG -fomit-frame-pointer -flto=thin -fuse-ld=lld -fPIE -pie -Xlinker --dependency-file=FEXCore/unittests/Emitter/CMakeFiles/Emitter_SVE_Tests.dir/link.d External/vixl/src/CMakeFiles/vixl.dir/code-buffer-vixl.cc.o External/vixl/src/CMakeFiles/vixl.dir/compiler-intrinsics-vixl.cc.o External/vixl/src/CMakeFiles/vixl.dir/cpu-features.cc.o External/vixl/src/CMakeFiles/vixl.dir/utils-vixl.cc.o External/vixl/src/CMakeFiles/vixl.dir/aarch64/assembler-aarch64.cc.o External/vixl/src/CMakeFiles/vixl.dir/aarch64/assembler-sve-aarch64.cc.o External/vixl/src/CMakeFiles/vixl.dir/aarch64/debugger-aarch64.cc.o External/vixl/src/CMakeFiles/vixl.dir/aarch64/decoder-aarch64.cc.o External/vixl/src/CMakeFiles/vixl.dir/aarch64/disasm-aarch64.cc.o External/vixl/src/CMakeFiles/vixl.dir/aarch64/cpu-aarch64.cc.o External/vixl/src/CMakeFiles/vixl.dir/aarch64/instructions-aarch64.cc.o External/vixl/src/CMakeFiles/vixl.dir/aarch64/macro-assembler-aarch64.cc.o External/vixl/src/CMakeFiles/vixl.dir/aarch64/macro-assembler-sve-aarch64.cc.o External/vixl/src/CMakeFiles/vixl.dir/aarch64/operands-aarch64.cc.o External/vixl/src/CMakeFiles/vixl.dir/aarch64/pointer-auth-aarch64.cc.o External/vixl/src/CMakeFiles/vixl.dir/aarch64/registers-aarch64.cc.o FEXCore/unittests/Emitter/CMakeFiles/Emitter_SVE_Tests.dir/SVE_Tests.cpp.o -o EmitterTests/Emitter_SVE_Tests  External/Catch2/src/libCatch2Main.a  FEXCore/Source/libFEXCore_Base.a  FEXCore/Source/libJemallocLibs.a  External/Catch2/src/libCatch2.a  /nix/store/pi9j5cp4jdqb8y0fwbky0cp16vzcddi3-fmt-10.2.1/lib/libfmt.so.10.2.1  /nix/store/4bz4qd9lardx0fmnc43h3wimsj5bagci-xxHash-0.8.3/lib/libxxhash.so  External/cephes/libcephes_128bit.a  External/SoftFloat-3e/libsoftfloat_3e.a  -ldl  External/jemalloc/libFEX_jemalloc.a  External/jemalloc_glibc/libFEX_jemalloc_glibc.a  -lpthread && cd /build/source/build/FEXCore/unittests/Emitter && /nix/store/9cbpyw2256lkll43i97438fhb26h0xvc-cmake-3.31.6/bin/cmake -D TEST_TARGET=Emitter_SVE_Tests -D TEST_EXECUTABLE=/build/source/build/EmitterTests/Emitter_SVE_Tests -D TEST_EXECUTOR= -D TEST_WORKING_DIR=/build/source/build/FEXCore/unittests/Emitter -D TEST_SPEC= -D TEST_EXTRA_ARGS= -D TEST_PROPERTIES= -D TEST_PREFIX= -D TEST_SUFFIX=.SVE_Tests.Emitter -D TEST_LIST=Emitter_SVE_Tests_TESTS -D TEST_REPORTER= -D TEST_OUTPUT_DIR= -D TEST_OUTPUT_PREFIX= -D TEST_OUTPUT_SUFFIX= -D TEST_DL_PATHS= -D CTEST_FILE=/build/source/build/FEXCore/unittests/Emitter/Emitter_SVE_Tests-b12d07c_tests.cmake -P /build/source/External/Catch2/extras/CatchAddTests.cmake
<jemalloc>: Unsupported system page size
<jemalloc>: Unsupported system page size
<jemalloc>: Unsupported system page size
terminate called without an active exception
CMake Error at /build/source/External/Catch2/extras/CatchAddTests.cmake:70 (message):
  Error running test executable
  '/build/source/build/EmitterTests/Emitter_SVE_Tests':

    Result: Subprocess aborted
    Output: 
```
