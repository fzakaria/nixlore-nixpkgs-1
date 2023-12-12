From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llama-cpp
Date: Tue, 12 Dec 2023 10:59:33 +0000
Message-ID: <272569.c1851811237@nixpkgs.nixlore.dev>
In-Reply-To: <272569@nixpkgs.nixlore.dev>
References: <272569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272569#issuecomment-1851811237
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `openblasSupport = false` worked  for me until I updated to the latest nixos-unstable:
```
       >   "-L/nix/store/sxr2bhshikyqylhbdk3zjwlxkw5pxns7-cudatoolkit-11.8.0-merged/bin/..//lib64/stubs"
       >   "-L/nix/store/sxr2bhshikyqylhbdk3zjwlxkw5pxns7-cudatoolkit-11.8.0-merged/bin/..//lib64"
       >
       >
       >   #$ CUDAFE_FLAGS=
       >
       >   #$ PTXAS_FLAGS=
       >
       >   #$ rm tmp/a_dlink.reg.c
       >
       >   #$ gcc -D__CUDA_ARCH__=520 -D__CUDA_ARCH_LIST__=520 -E -x c++
       >   -DCUDA_DOUBLE_MATH_FUNCTIONS -D__CUDACC__ -D__NVCC__
       >   "-I/nix/store/sxr2bhshikyqylhbdk3zjwlxkw5pxns7-cudatoolkit-11.8.0-merged/bin/..//include"
       >   -D__CUDACC_VER_MAJOR__=11 -D__CUDACC_VER_MINOR__=8
       >   -D__CUDACC_VER_BUILD__=89 -D__CUDA_API_VER_MAJOR__=11
       >   -D__CUDA_API_VER_MINOR__=8 -D__NVCC_DIAG_PRAGMA_SUPPORT__=1 -include
       >   "cuda_runtime.h" -m64 "CMakeCUDACompilerId.cu" -o
       >   "tmp/CMakeCUDACompilerId.cpp1.ii"
       >
       >   In file included from
       >   /nix/store/i1xwyzjcyyz2msv89blck1afz4am979n-cudatoolkit-11.8.0/include/cuda_runtime.h:83,
       >
       >
       >                    from <command-line>:
       >
       >
       >   /nix/store/i1xwyzjcyyz2msv89blck1afz4am979n-cudatoolkit-11.8.0/include/crt/host_config.h:132:2:
       >   error: #error -- unsupported GNU version! gcc versions later than 11 are
       >   not supported! The nvcc flag '-allow-unsupported-compiler' can be used to
       >   override this version check; however, using an unsupported host compiler
       >   may cause compilation failure or incorrect run time execution.  Use at your
       >   own risk.
       >
       >     132 | #error -- unsupported GNU version! gcc versions later than 11 are not supported! The nvcc flag '-allow-unsupported-compiler' can be used to override this version check; however, using an unsupported host compiler may cause compilation failure or incorrect run time execution. Use at your own risk.
       >         |  ^~~~~
       >
       >   # --error 0x1 --
       >
       >
       >
       >
       >
       > Call Stack (most recent call first):
       >   /nix/store/vnhl4zdy7igx9gd3q1d548vwzz15a9ma-cmake-3.27.7/share/cmake-3.27/Modules/CMakeDetermineCompilerId.cmake:8 (CMAKE_DETERMINE_COMPILER_ID_BUILD)
       >   /nix/store/vnhl4zdy7igx9gd3q1d548vwzz15a9ma-cmake-3.27.7/share/cmake-3.27/Modules/CMakeDetermineCompilerId.cmake:53 (__determine_compiler_id_test)
       >   /nix/store/vnhl4zdy7igx9gd3q1d548vwzz15a9ma-cmake-3.27.7/share/cmake-3.27/Modules/CMakeDetermineCUDACompiler.cmake:307 (CMAKE_DETERMINE_COMPILER_ID)
       >   CMakeLists.txt:266 (enable_language)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/1yx1q8s57ld4ccsn9d3sk6ndcq5yka99-llama-cpp-1573.drv'.
error: 1 dependencies of derivation '/nix/store/b9pr1axpr2sf748xsf8sm4hkrjfvk57b-ollama-0.1.11.drv' failed to build
```
I fixerd it with
```
diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index 77a452a26cb0..adb610ddfb7a 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -4,7 +4,7 @@
 , fetchFromGitHub
 , fetchpatch
 , nix-update-script
-, stdenv
+, gcc11Stdenv
 , symlinkJoin
 
 , config
@@ -23,6 +23,9 @@
 }:
 
 let
+
+  stdenv = gcc11Stdenv;
+
   cudatoolkit_joined = symlinkJoin {
     name = "${cudaPackages.cudatoolkit.name}-merged";
     paths = [
     ```
