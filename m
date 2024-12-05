From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmvg: only build with openmp when stdenv isClang
Date: Thu, 05 Dec 2024 07:23:01 +0000
Message-ID: <347729.r2480726403@nixpkgs.nixlore.dev>
In-Reply-To: <347729@nixpkgs.nixlore.dev>
References: <347729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347729#pullrequestreview-2480726403
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this PR with `.override { stdenv = clangStdenv; }` and got this error:
```
In file included from /build/source/src/openMVG/features/akaze/AKAZE.cpp:10:
/build/source/src/openMVG/image/image_filtering.hpp:317:12: error: SSE2 register return with SSE2 disabled
  317 | inline Vec ComputeGaussianKernel( const size_t size , const double sigma )
      |            ^
/build/source/src/openMVG/image/image_filtering.hpp:317:12: error: SSE2 register return with SSE2 disabled
PLEASE submit a bug report to https://github.com/llvm/llvm-project/issues/ and include the crash backtrace, preprocessed source, and associated run script.
```
It looks like an internal compiler error. Note that I built after merging into staging. I am getting the same error on master however.
```
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY

[0m
-- Build files have been written to: /build/source
cmake: enabled parallel installing
configurePhase completed in 41 seconds
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/2l2galvq6zxjafp43ar4z87znk3xwccn-bash-5.2p37/bin/bash
[  0%] [32mBuilding CXX object third_party/stlplus3/CMakeFiles/openMVG_stlplus.dir/filesystemSimplified/file_system.cpp.o[0m
[  1%] [32mBuilding CXX object third_party/stlplus3/CMakeFiles/openMVG_stlplus.dir/filesystemSimplified/portability_fixes.cpp.o[0m
[  1%] [32mBuilding CXX object third_party/stlplus3/CMakeFiles/openMVG_stlplus.dir/filesystemSimplified/wildcard.cpp.o[0m
[  1%] [32m[1mLinking CXX static library ../../Linux-x86_64-Release/libopenMVG_stlplus.a[0m
[  1%] Built target openMVG_stlplus
[  2%] [32mBuilding CXX object third_party/easyexif/CMakeFiles/openMVG_easyexif.dir/exif.cpp.o[0m
[  2%] [32m[1mLinking CXX static library ../../Linux-x86_64-Release/libopenMVG_easyexif.a[0m
[  2%] Built target openMVG_easyexif
[  3%] [32mBuilding CXX object third_party/fast/CMakeFiles/openMVG_fast.dir/fast.c.o[0m
clang++: [0;1;35mwarning: [0m[1mtreating 'c' input as 'c++' when in C++ mode, this behavior is deprecated [-Wdeprecated][0m
[  3%] [32mBuilding CXX object third_party/fast/CMakeFiles/openMVG_fast.dir/fast_10.c.o[0m
clang++: [0;1;35mwarning: [0m[1mtreating 'c' input as 'c++' when in C++ mode, this behavior is deprecated [-Wdeprecated][0m
[  4%] [32mBuilding CXX object third_party/fast/CMakeFiles/openMVG_fast.dir/fast_11.c.o[0m
clang++: [0;1;35mwarning: [0m[1mtreating 'c' input as 'c++' when in C++ mode, this behavior is deprecated [-Wdeprecated][0m
[  4%] [32mBuilding CXX object third_party/fast/CMakeFiles/openMVG_fast.dir/fast_12.c.o[0m
clang++: [0;1;35mwarning: [0m[1mtreating 'c' input as 'c++' when in C++ mode, this behavior is deprecated [-Wdeprecated][0m
[  4%] [32mBuilding CXX object third_party/fast/CMakeFiles/openMVG_fast.dir/fast_9.c.o[0m
clang++: [0;1;35mwarning: [0m[1mtreating 'c' input as 'c++' when in C++ mode, this behavior is deprecated [-Wdeprecated][0m
[  5%] [32mBuilding CXX object third_party/fast/CMakeFiles/openMVG_fast.dir/nonmax.c.o[0m
clang++: [0;1;35mwarning: [0m[1mtreating 'c' input as 'c++' when in C++ mode, this behavior is deprecated [-Wdeprecated][0m
[  5%] [32m[1mLinking CXX static library ../../Linux-x86_64-Release/libopenMVG_fast.a[0m
[  5%] Built target openMVG_fast
[  6%] [32mBuilding CXX object openMVG/exif/CMakeFiles/openMVG_exif.dir/exif_IO_EasyExif.cpp.o[0m
[  6%] [32m[1mLinking CXX shared library ../../Linux-x86_64-Release/libopenMVG_exif.so[0m
[  6%] Built target openMVG_exif
[  7%] [32mBuilding CXX object openMVG/features/CMakeFiles/openMVG_features.dir/akaze/AKAZE.cpp.o[0m
In file included from /build/source/src/openMVG/features/akaze/AKAZE.cpp:10:
[1m/build/source/src/openMVG/image/image_filtering.hpp:317:12: [0m[0;1;31merror: [0m[1mSSE2 register return with SSE2 disabled[0m
  317 | inline Vec ComputeGaussianKernel( const size_t size , const double sigma )[0m
      | [0;1;32m           ^
[0m[1m/build/source/src/openMVG/image/image_filtering.hpp:317:12: [0m[0;1;31merror: [0m[1mSSE2 register return with SSE2 disabled[0m
PLEASE submit a bug report to https://github.com/llvm/llvm-project/issues/ and include the crash backtrace, preprocessed source, and associated run script.
Stack dump:
0.	Program arguments: /nix/store/i9h6y1mc19x71n5djrz1v3vhgxp6k916-clang-18.1.8/bin/clang++ @/build/cc-params.3FZ2sm
1.	<eof> parser at end of file
2.	Code generation
3.	Running pass 'Function Pass Manager' on module '/build/source/src/openMVG/features/akaze/AKAZE.cpp'.
4.	Running pass 'X86 FP Stackifier' on function '@_ZN7openMVG5image21ComputeGaussianKernelEmd'
Stack dump without symbol names (ensure you have llvm-symbolizer in your PATH or set the environment var `LLVM_SYMBOLIZER_PATH` to point to it):
0  libLLVM.so.18.1      0x00007fffec0dd2de llvm::sys::PrintStackTrace(llvm::raw_ostream&, int) + 62
1  libLLVM.so.18.1      0x00007fffec0db04c llvm::sys::CleanupOnSignal(unsigned long) + 140
2  libLLVM.so.18.1      0x00007fffebfcd498
3  libc.so.6            0x00007fffeac47620
4  libLLVM.so.18.1      0x00007fffeffa21e4
5  libLLVM.so.18.1      0x00007fffeffa438b
6  libLLVM.so.18.1      0x00007fffec607378
7  libLLVM.so.18.1      0x00007fffec287d19 llvm::FPPassManager::runOnFunction(llvm::Function&) + 1113
8  libLLVM.so.18.1      0x00007fffec28806c llvm::FPPassManager::runOnModule(llvm::Module&) + 44
9  libLLVM.so.18.1      0x00007fffec288a6e llvm::legacy::PassManagerImpl::run(llvm::Module&) + 1054
10 libclang-cpp.so.18.1 0x00007ffff5cac396
11 libclang-cpp.so.18.1 0x00007ffff5cac992 clang::EmitBackendOutput(clang::DiagnosticsEngine&, clang::HeaderSearchOptions const&, clang::CodeGenOptions const&, clang::TargetOptions const&, clang::LangOptions const&, llvm::StringRef, llvm::Module*, clang::BackendAction, llvm::IntrusiveRefCntPtr<llvm::vfs::FileSystem>, std::unique_ptr<llvm::raw_pwrite_stream, std::default_delete<llvm::raw_pwrite_stream>>, clang::BackendConsumer*) + 658
12 libclang-cpp.so.18.1 0x00007ffff611025e clang::BackendConsumer::HandleTranslationUnit(clang::ASTContext&) + 1054
13 libclang-cpp.so.18.1 0x00007ffff4a11ec9 clang::ParseAST(clang::Sema&, bool, bool) + 1177
14 libclang-cpp.so.18.1 0x00007ffff6ad13f9 clang::FrontendAction::Execute() + 201
15 libclang-cpp.so.18.1 0x00007ffff6a4c099 clang::CompilerInstance::ExecuteAction(clang::FrontendAction&) + 297
16 libclang-cpp.so.18.1 0x00007ffff6b5e3db clang::ExecuteCompilerInvocation(clang::CompilerInstance*) + 523
17 clang++              0x0000000000416a46 cc1_main(llvm::ArrayRef<char const*>, char const*, void*) + 5078
18 clang++              0x000000000040edea
19 libclang-cpp.so.18.1 0x00007ffff6697949
20 libLLVM.so.18.1      0x00007fffebfcd8d3 llvm::CrashRecoveryContext::RunSafely(llvm::function_ref<void ()>) + 35
21 libclang-cpp.so.18.1 0x00007ffff6698051
22 libclang-cpp.so.18.1 0x00007ffff665eee4 clang::driver::Compilation::ExecuteCommand(clang::driver::Command const&, clang::driver::Command const*&, bool) const + 164
23 libclang-cpp.so.18.1 0x00007ffff665fa0d clang::driver::Compilation::ExecuteJobs(clang::driver::JobList const&, llvm::SmallVectorImpl<std::pair<int, clang::driver::Command const*>>&, bool) const + 301
24 libclang-cpp.so.18.1 0x00007ffff66725c4 clang::driver::Driver::ExecuteCompilation(clang::driver::Compilation&, llvm::SmallVectorImpl<std::pair<int, clang::driver::Command const*>>&) + 372
25 clang++              0x00000000004140a2 clang_main(int, char**, llvm::ToolContext const&) + 8562
26 clang++              0x000000000040e106 main + 102
27 libc.so.6            0x00007fffeac3127e
28 libc.so.6            0x00007fffeac31339 __libc_start_main + 137
29 clang++              0x000000000040e165 _start + 37
clang++: [0;1;31merror: [0m[1mclang frontend command failed with exit code 139 (use -v to see invocation)[0m
clang version 18.1.8
Target: x86_64-unknown-linux-gnu
Thread model: posix
InstalledDir: /nix/store/i9h6y1mc19x71n5djrz1v3vhgxp6k916-clang-18.1.8/bin
clang++: [0;1;36mnote: [0mdiagnostic msg: 
********************

PLEASE ATTACH THE FOLLOWING FILES TO THE BUG REPORT:
Preprocessed source(s) and associated run script(s) are located at:[0m
clang++: [0;1;36mnote: [0mdiagnostic msg: /build/AKAZE-e69ae2.cpp[0m
clang++: [0;1;36mnote: [0mdiagnostic msg: /build/AKAZE-e69ae2.sh[0m
clang++: [0;1;36mnote: [0mdiagnostic msg: 

********************[0m
make[2]: *** [openMVG/features/CMakeFiles/openMVG_features.dir/build.make:76: openMVG/features/CMakeFiles/openMVG_features.dir/akaze/AKAZE.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1279: openMVG/features/CMakeFiles/openMVG_features.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```
