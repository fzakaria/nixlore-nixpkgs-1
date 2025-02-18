From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.dyld: reinit at 1241.17
Date: Tue, 18 Feb 2025 17:29:17 +0000
Message-ID: <383137.rc1960194251@nixpkgs.nixlore.dev>
In-Reply-To: <383137.rc1960089325@nixpkgs.nixlore.dev>
References: <383137@nixpkgs.nixlore.dev> <383137.rc1960089325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383137#discussion_r1960194251
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/dyld/meson.build.in b/pkgs/os-specific/darwin/apple-source-releases/dyld/meson.build.in
> @@ -0,0 +1,205 @@
> [...]
> +    'c', 'cpp',
> +    default_options : { 'cpp_std': 'c++20' },
> +    version : '@version@'
> +)
> +add_project_arguments(
> +    # Prevent build failures due to these targets not being defined
> +    '-DTARGET_OS_BRIDGE=0',
> +    '-DTARGET_OS_EXCLAVEKIT=0',

dyld isn’t in the bootstrap, so that’s not a concern. Failing to define these results in errors (see below).
```
[1/58] Compiling C object libminidyld.a.p/libdyld_CrashReporterAnnotations.c.o
[2/58] Compiling C object libcorecrypto.a.p/compat_corecrypto_ccdigest.c.o
[3/58] Compiling C object libcorecrypto.a.p/compat_corecrypto_ccsha1.c.o
[4/58] Compiling C object libcorecrypto.a.p/compat_corecrypto_ccsha2.c.o
[5/58] Linking static target libcorecrypto.a
[6/58] Compiling C++ object dsc_extractor.p/other-tools_dsc_extractor_bin.cpp.o
[7/58] Compiling C++ object dsc_extractor.bundle.p/common_Diagnostics.cpp.o
[8/58] Compiling C++ object dyld_info.p/common_Diagnostics.cpp.o
[9/58] Compiling C++ object liblsl.a.p/lsl_PVLEInt64.cpp.o
FAILED: liblsl.a.p/lsl_PVLEInt64.cpp.o 
clang++ -Iliblsl.a.p -I. -I.. -I../common -I../dyld -I../include -I../mach_o -I../cache-builder -I../cache_builder -I../libdyld -I../lsl -fdiagnostics-color=always -D_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_FAST -Wall -Winvalid-pch -std=c++20 -O3 -DSUPPORT_ARCH_arm64e=1 -DSUPPORT_ARCH_arm64_32=1 -Wmost -Wimplicit-fallthrough -Wno-unknown-pragmas -Wno-assume -Wformat-nonliteral -Wno-vla-extension -Wundef-prefix=SUPPORT_ -DPRIVATE -MD -MQ liblsl.a.p/lsl_PVLEInt64.cpp.o -MF liblsl.a.p/lsl_PVLEInt64.cpp.o.d -o liblsl.a.p/lsl_PVLEInt64.cpp.o -c ../lsl/PVLEInt64.cpp
../lsl/PVLEInt64.cpp:27:6: error: 'TARGET_OS_EXCLAVEKIT' is not defined, evaluates to 0 [-Werror,-Wundef-prefix=TARGET_OS_,SUPPORT_]
   27 | #if !TARGET_OS_EXCLAVEKIT
      |      ^
1 error generated.
[10/58] Compiling C++ object libminidyld.a.p/mach_o_GradedArchitectures.cpp.o
[11/58] Compiling C++ object liblsl.a.p/lsl_CRC32c.cpp.o
FAILED: liblsl.a.p/lsl_CRC32c.cpp.o 
clang++ -Iliblsl.a.p -I. -I.. -I../common -I../dyld -I../include -I../mach_o -I../cache-builder -I../cache_builder -I../libdyld -I../lsl -fdiagnostics-color=always -D_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_FAST -Wall -Winvalid-pch -std=c++20 -O3 -DSUPPORT_ARCH_arm64e=1 -DSUPPORT_ARCH_arm64_32=1 -Wmost -Wimplicit-fallthrough -Wno-unknown-pragmas -Wno-assume -Wformat-nonliteral -Wno-vla-extension -Wundef-prefix=SUPPORT_ -DPRIVATE -MD -MQ liblsl.a.p/lsl_CRC32c.cpp.o -MF liblsl.a.p/lsl_CRC32c.cpp.o.d -o liblsl.a.p/lsl_CRC32c.cpp.o -c ../lsl/CRC32c.cpp
../lsl/CRC32c.cpp:29:6: error: 'TARGET_OS_EXCLAVEKIT' is not defined, evaluates to 0 [-Werror,-Wundef-prefix=TARGET_OS_,SUPPORT_]
   29 | #if !TARGET_OS_EXCLAVEKIT
      |      ^
1 error generated.
[12/58] Compiling C++ object dsc_extractor.bundle.p/common_MachOFile.cpp.o
FAILED: dsc_extractor.bundle.p/common_MachOFile.cpp.o 
clang++ -Idsc_extractor.bundle.p -I. -I.. -I../common -I../dyld -I../include -I../mach_o -I../cache-builder -I../cache_builder -I../compat -I../lsl -I/nix/store/1gwmxz7nmgassnbj75yv3lbcrmzq3x23-openssl-3.4.1-dev/include -fdiagnostics-color=always -D_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_FAST -Wall -Winvalid-pch -std=c++20 -O3 -DSUPPORT_ARCH_arm64e=1 -DSUPPORT_ARCH_arm64_32=1 -Wmost -Wimplicit-fallthrough -Wno-unknown-pragmas -Wno-assume -Wformat-nonliteral -Wno-vla-extension -Wundef-prefix=SUPPORT_ -DBUILDING_SHARED_CACHE_EXTRACTOR=1 -MD -MQ dsc_extractor.bundle.p/common_MachOFile.cpp.o -MF dsc_extractor.bundle.p/common_MachOFile.cpp.o.d -o dsc_extractor.bundle.p/common_MachOFile.cpp.o -c ../common/MachOFile.cpp
../common/MachOFile.cpp:755:7: error: 'TARGET_OS_BRIDGE' is not defined, evaluates to 0 [-Werror,-Wundef-prefix=TARGET_OS_,SUPPORT_]
  755 | #elif TARGET_OS_BRIDGE
      |       ^
1 error generated.
[13/58] Compiling C++ object libminidyld.a.p/common_MachOLoaded.cpp.o
[14/58] Compiling C++ object libminidyld.a.p/mach_o_ChainedFixups.cpp.o
[15/58] Compiling C++ object libminidyld.a.p/common_CachePatching.cpp.o
[16/58] Compiling C++ object dsc_extractor.bundle.p/other-tools_dsc_iterator.cpp.o
FAILED: dsc_extractor.bundle.p/other-tools_dsc_iterator.cpp.o 
clang++ -Idsc_extractor.bundle.p -I. -I.. -I../common -I../dyld -I../include -I../mach_o -I../cache-builder -I../cache_builder -I../compat -I../lsl -I/nix/store/1gwmxz7nmgassnbj75yv3lbcrmzq3x23-openssl-3.4.1-dev/include -fdiagnostics-color=always -D_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_FAST -Wall -Winvalid-pch -std=c++20 -O3 -DSUPPORT_ARCH_arm64e=1 -DSUPPORT_ARCH_arm64_32=1 -Wmost -Wimplicit-fallthrough -Wno-unknown-pragmas -Wno-assume -Wformat-nonliteral -Wno-vla-extension -Wundef-prefix=SUPPORT_ -DBUILDING_SHARED_CACHE_EXTRACTOR=1 -MD -MQ dsc_extractor.bundle.p/other-tools_dsc_iterator.cpp.o -MF dsc_extractor.bundle.p/other-tools_dsc_iterator.cpp.o.d -o dsc_extractor.bundle.p/other-tools_dsc_iterator.cpp.o -c ../other-tools/dsc_iterator.cpp
../other-tools/dsc_iterator.cpp:27:6: error: 'TARGET_OS_EXCLAVEKIT' is not defined, evaluates to 0 [-Werror,-Wundef-prefix=TARGET_OS_,SUPPORT_]
   27 | #if !TARGET_OS_EXCLAVEKIT
      |      ^
../other-tools/dsc_iterator.cpp:72:22: warning: variable 'index' set but not used [-Wunused-but-set-variable]
   72 |     __block uint32_t index = 0;
      |                      ^
1 warning and 1 error generated.
[17/58] Compiling C++ object libminidyld.a.p/common_MachOLayout.cpp.o
[18/58] Compiling C++ object dsc_extractor.bundle.p/common_MachOLayout.cpp.o
[19/58] Compiling C++ object liblsl.a.p/lsl_Allocator.cpp.o
FAILED: liblsl.a.p/lsl_Allocator.cpp.o 
clang++ -Iliblsl.a.p -I. -I.. -I../common -I../dyld -I../include -I../mach_o -I../cache-builder -I../cache_builder -I../libdyld -I../lsl -fdiagnostics-color=always -D_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_FAST -Wall -Winvalid-pch -std=c++20 -O3 -DSUPPORT_ARCH_arm64e=1 -DSUPPORT_ARCH_arm64_32=1 -Wmost -Wimplicit-fallthrough -Wno-unknown-pragmas -Wno-assume -Wformat-nonliteral -Wno-vla-extension -Wundef-prefix=SUPPORT_ -DPRIVATE -MD -MQ liblsl.a.p/lsl_Allocator.cpp.o -MF liblsl.a.p/lsl_Allocator.cpp.o.d -o liblsl.a.p/lsl_Allocator.cpp.o -c ../lsl/Allocator.cpp
In file included from ../lsl/Allocator.cpp:41:
../lsl/BTree.h:310:15: warning: explicit specialization cannot have a storage class [-Wexplicit-specialization-storage-class]
  310 |     constexpr static uint8_t getInteriorNodeCapacity<2>() {
      |               ^~~~~~
../lsl/BTree.h:326:15: warning: explicit specialization cannot have a storage class [-Wexplicit-specialization-storage-class]
  326 |     constexpr static uint8_t getLeafNodeCapacity<2>(uint16_t targetSize) {
      |               ^~~~~~
../lsl/BTree.h:986:25: warning: variable 'count' set but not used [-Wunused-but-set-variable]
  986 |         static uint64_t count = 0;
      |                         ^
In file included from ../lsl/Allocator.cpp:46:
In file included from ../dyld/DyldRuntimeState.h:30:
../include/mach-o/dyld_priv.h:363:5: error: 'TARGET_OS_BRIDGE' is not defined, evaluates to 0 [-Werror,-Wundef-prefix=TARGET_OS_,SUPPORT_]
  363 | #if TARGET_OS_BRIDGE
      |     ^
3 warnings and 1 error generated.
[20/58] Compiling C++ object dsc_extractor.bundle.p/common_DyldSharedCache.cpp.o
FAILED: dsc_extractor.bundle.p/common_DyldSharedCache.cpp.o 
clang++ -Idsc_extractor.bundle.p -I. -I.. -I../common -I../dyld -I../include -I../mach_o -I../cache-builder -I../cache_builder -I../compat -I../lsl -I/nix/store/1gwmxz7nmgassnbj75yv3lbcrmzq3x23-openssl-3.4.1-dev/include -fdiagnostics-color=always -D_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_FAST -Wall -Winvalid-pch -std=c++20 -O3 -DSUPPORT_ARCH_arm64e=1 -DSUPPORT_ARCH_arm64_32=1 -Wmost -Wimplicit-fallthrough -Wno-unknown-pragmas -Wno-assume -Wformat-nonliteral -Wno-vla-extension -Wundef-prefix=SUPPORT_ -DBUILDING_SHARED_CACHE_EXTRACTOR=1 -MD -MQ dsc_extractor.bundle.p/common_DyldSharedCache.cpp.o -MF dsc_extractor.bundle.p/common_DyldSharedCache.cpp.o.d -o dsc_extractor.bundle.p/common_DyldSharedCache.cpp.o -c ../common/DyldSharedCache.cpp
../common/DyldSharedCache.cpp:27:6: error: 'TARGET_OS_EXCLAVEKIT' is not defined, evaluates to 0 [-Werror,-Wundef-prefix=TARGET_OS_,SUPPORT_]
   27 | #if !TARGET_OS_EXCLAVEKIT
      |      ^
In file included from ../common/DyldSharedCache.cpp:37:
../include/mach-o/dyld_priv.h:363:5: error: 'TARGET_OS_BRIDGE' is not defined, evaluates to 0 [-Werror,-Wundef-prefix=TARGET_OS_,SUPPORT_]
  363 | #if TARGET_OS_BRIDGE
      |     ^
../common/DyldSharedCache.cpp:1998:40: warning: variable 'opts' set but not used [-Wunused-but-set-variable]
 1998 |     if ( const ObjCOptimizationHeader* opts = this->objcOpts() )
      |                                        ^
1 warning and 2 errors generated.
[21/58] Compiling C++ object dsc_extractor.bundle.p/other-tools_dsc_extractor.cpp.o
FAILED: dsc_extractor.bundle.p/other-tools_dsc_extractor.cpp.o 
clang++ -Idsc_extractor.bundle.p -I. -I.. -I../common -I../dyld -I../include -I../mach_o -I../cache-builder -I../cache_builder -I../compat -I../lsl -I/nix/store/1gwmxz7nmgassnbj75yv3lbcrmzq3x23-openssl-3.4.1-dev/include -fdiagnostics-color=always -D_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_FAST -Wall -Winvalid-pch -std=c++20 -O3 -DSUPPORT_ARCH_arm64e=1 -DSUPPORT_ARCH_arm64_32=1 -Wmost -Wimplicit-fallthrough -Wno-unknown-pragmas -Wno-assume -Wformat-nonliteral -Wno-vla-extension -Wundef-prefix=SUPPORT_ -DBUILDING_SHARED_CACHE_EXTRACTOR=1 -MD -MQ dsc_extractor.bundle.p/other-tools_dsc_extractor.cpp.o -MF dsc_extractor.bundle.p/other-tools_dsc_extractor.cpp.o.d -o dsc_extractor.bundle.p/other-tools_dsc_extractor.cpp.o -c ../other-tools/dsc_extractor.cpp
../other-tools/dsc_extractor.cpp:27:6: error: 'TARGET_OS_EXCLAVEKIT' is not defined, evaluates to 0 [-Werror,-Wundef-prefix=TARGET_OS_,SUPPORT_]
   27 | #if !TARGET_OS_EXCLAVEKIT
      |      ^
1 error generated.
[22/58] Compiling C++ object dyld_info.p/cache-builder_FileUtils.cpp.o
[23/58] Compiling C++ object dyld_info.p/common_DyldSharedCache.cpp.o
FAILED: dyld_info.p/common_DyldSharedCache.cpp.o 
clang++ -Idyld_info.p -I. -I.. -I../common -I../dyld -I../include -I../mach_o -I../cache-builder -I../cache_builder -I../compat -I../lsl -I/nix/store/1gwmxz7nmgassnbj75yv3lbcrmzq3x23-openssl-3.4.1-dev/include -fdiagnostics-color=always -D_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_FAST -Wall -Winvalid-pch -std=c++20 -O3 -DSUPPORT_ARCH_arm64e=1 -DSUPPORT_ARCH_arm64_32=1 -Wmost -Wimplicit-fallthrough -Wno-unknown-pragmas -Wno-assume -Wformat-nonliteral -Wno-vla-extension -Wundef-prefix=SUPPORT_ -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS -DBUILDING_DYLDINFO=1 -DBUILDING_FOR_TOOLCHAIN=1 -MD -MQ dyld_info.p/common_DyldSharedCache.cpp.o -MF dyld_info.p/common_DyldSharedCache.cpp.o.d -o dyld_info.p/common_DyldSharedCache.cpp.o -c ../common/DyldSharedCache.cpp
../common/DyldSharedCache.cpp:27:6: error: 'TARGET_OS_EXCLAVEKIT' is not defined, evaluates to 0 [-Werror,-Wundef-prefix=TARGET_OS_,SUPPORT_]
   27 | #if !TARGET_OS_EXCLAVEKIT
      |      ^
In file included from ../common/DyldSharedCache.cpp:37:
../include/mach-o/dyld_priv.h:363:5: error: 'TARGET_OS_BRIDGE' is not defined, evaluates to 0 [-Werror,-Wundef-prefix=TARGET_OS_,SUPPORT_]
  363 | #if TARGET_OS_BRIDGE
      |     ^
../common/DyldSharedCache.cpp:1998:40: warning: variable 'opts' set but not used [-Wunused-but-set-variable]
 1998 |     if ( const ObjCOptimizationHeader* opts = this->objcOpts() )
      |                                        ^
1 warning and 2 errors generated.
[24/58] Compiling C++ object dyld_info.p/common_MachOAnalyzer.cpp.o
../common/MachOAnalyzer.cpp:203:2: warning: misleading indentation; statement is not part of the previous 'if' [-Wmisleading-indentation]
  203 |         void* mappedSlice = ::mmap(nullptr, (size_t)sliceSize, PROT_READ, MAP_PRIVATE, fd, sliceOffset);
      |         ^
../common/MachOAnalyzer.cpp:199:5: note: previous statement is here
  199 |     if ( fd == -1 )
      |     ^
1 warning generated.
ninja: build stopped: subcommand failed.
```
