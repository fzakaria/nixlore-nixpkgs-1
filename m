From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.compiler-rt: use lib.cmake functions
Date: Sun, 30 Mar 2025 06:27:27 +0000
Message-ID: <394539.patch.be3135c710fc@nixpkgs.nixlore.dev>
In-Reply-To: <394539@nixpkgs.nixlore.dev>
References: <394539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394539/commits/be3135c710fcaf05255c64e984c7be1391cf0450
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llvm/common/compiler-rt/default.nix       | 62 +++++++++----------
 1 file changed, 31 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index 1c9841f7501d..3c07e8c5ab0a 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -177,84 +177,84 @@ stdenv.mkDerivation {
 
   cmakeFlags =
     [
-      "-DCOMPILER_RT_DEFAULT_TARGET_ONLY=ON"
-      "-DCMAKE_C_COMPILER_TARGET=${stdenv.hostPlatform.config}"
-      "-DCMAKE_ASM_COMPILER_TARGET=${stdenv.hostPlatform.config}"
+      (lib.cmakeBool "COMPILER_RT_DEFAULT_TARGET_ONLY" true)
+      (lib.cmakeFeature "CMAKE_C_COMPILER_TARGET" stdenv.hostPlatform.config)
+      (lib.cmakeFeature "CMAKE_ASM_COMPILER_TARGET" stdenv.hostPlatform.config)
     ]
     ++ lib.optionals (haveLibc && stdenv.hostPlatform.libc == "glibc") [
-      "-DSANITIZER_COMMON_CFLAGS=-I${libxcrypt}/include"
+      (lib.cmakeFeature "SANITIZER_COMMON_CFLAGS" "-I${libxcrypt}/include")
     ]
     ++ lib.optionals (useLLVM && haveLibc && stdenv.cc.libcxx == libcxx) [
-      "-DSANITIZER_CXX_ABI=libcxxabi"
-      "-DSANITIZER_CXX_ABI_LIBNAME=libcxxabi"
-      "-DCOMPILER_RT_USE_BUILTINS_LIBRARY=ON"
+      (lib.cmakeFeature "SANITIZER_CXX_ABI" "libcxxabi")
+      (lib.cmakeFeature "SANITIZER_CXX_ABI_LIBNAME" "libcxxabi")
+      (lib.cmakeBool "COMPILER_RT_USE_BUILTINS_LIBRARY" true)
     ]
     ++
       lib.optionals
         ((!haveLibc || bareMetal || isMusl || isAarch64) && (lib.versions.major release_version == "13"))
         [
-          "-DCOMPILER_RT_BUILD_LIBFUZZER=OFF"
+          (lib.cmakeBool "COMPILER_RT_BUILD_LIBFUZZER" false)
         ]
     ++ lib.optionals (useLLVM && haveLibc) [
-      "-DCOMPILER_RT_BUILD_SANITIZERS=ON"
+      (lib.cmakeBool "COMPILER_RT_BUILD_SANITIZERS" true)
     ]
     ++ lib.optionals (noSanitizers) [
-      "-DCOMPILER_RT_BUILD_SANITIZERS=OFF"
+      (lib.cmakeBool "COMPILER_RT_BUILD_SANITIZERS" false)
     ]
     ++ lib.optionals ((useLLVM && !haveLibcxx) || !haveLibc || bareMetal || isMusl || isDarwinStatic) [
-      "-DCOMPILER_RT_BUILD_XRAY=OFF"
-      "-DCOMPILER_RT_BUILD_LIBFUZZER=OFF"
-      "-DCOMPILER_RT_BUILD_MEMPROF=OFF"
-      "-DCOMPILER_RT_BUILD_ORC=OFF" # may be possible to build with musl if necessary
+      (lib.cmakeBool "COMPILER_RT_BUILD_XRAY" false)
+      (lib.cmakeBool "COMPILER_RT_BUILD_LIBFUZZER" false)
+      (lib.cmakeBool "COMPILER_RT_BUILD_MEMPROF" false)
+      (lib.cmakeBool "COMPILER_RT_BUILD_ORC" false) # may be possible to build with musl if necessary
     ]
     ++ lib.optionals (useLLVM && haveLibc) [
-      "-DCOMPILER_RT_BUILD_PROFILE=ON"
+      (lib.cmakeBool "COMPILER_RT_BUILD_PROFILE" true)
     ]
     ++ lib.optionals (!haveLibc || bareMetal) [
-      "-DCOMPILER_RT_BUILD_PROFILE=OFF"
+      (lib.cmakeBool "COMPILER_RT_BUILD_PROFILE" false)
     ]
     ++ lib.optionals (!haveLibc || bareMetal || isDarwinStatic) [
-      "-DCMAKE_CXX_COMPILER_WORKS=ON"
+      (lib.cmakeBool "CMAKE_CXX_COMPILER_WORKS" true)
     ]
     ++ lib.optionals (!haveLibc || bareMetal) [
-      "-DCMAKE_C_COMPILER_WORKS=ON"
-      "-DCOMPILER_RT_BAREMETAL_BUILD=ON"
-      "-DCMAKE_SIZEOF_VOID_P=${toString (stdenv.hostPlatform.parsed.cpu.bits / 8)}"
+      (lib.cmakeBool "CMAKE_C_COMPILER_WORKS" true)
+      (lib.cmakeBool "COMPILER_RT_BAREMETAL_BUILD" true)
+      (lib.cmakeFeature "CMAKE_SIZEOF_VOID_P" (toString (stdenv.hostPlatform.parsed.cpu.bits / 8)))
     ]
     ++ lib.optionals (!haveLibc) [
-      "-DCMAKE_C_FLAGS=-nodefaultlibs"
+      (lib.cmakeFeature "CMAKE_C_FLAGS" "-nodefaultlibs")
     ]
     ++ lib.optionals (useLLVM) [
-      "-DCOMPILER_RT_BUILD_BUILTINS=ON"
+      (lib.cmakeBool "COMPILER_RT_BUILD_BUILTINS" true)
       #https://stackoverflow.com/questions/53633705/cmake-the-c-compiler-is-not-able-to-compile-a-simple-test-program
-      "-DCMAKE_TRY_COMPILE_TARGET_TYPE=STATIC_LIBRARY"
+      (lib.cmakeFeature "CMAKE_TRY_COMPILE_TARGET_TYPE" "STATIC_LIBRARY")
     ]
     ++ lib.optionals (bareMetal) [
-      "-DCOMPILER_RT_OS_DIR=baremetal"
+      (lib.cmakeFeature "COMPILER_RT_OS_DIR" "baremetal")
     ]
     ++ lib.optionals (stdenv.hostPlatform.isDarwin) (
       lib.optionals (lib.versionAtLeast release_version "16") [
-        "-DCMAKE_LIPO=${lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}lipo"
+        (lib.cmakeFeature "CMAKE_LIPO" "${lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}lipo")
       ]
       ++ lib.optionals (!haveLibcxx) [
         # Darwin fails to detect that the compiler supports the `-g` flag when there is no libc++ during the
         # compiler-rt bootstrap, which prevents compiler-rt from building. The `-g` flag is required by the
         # Darwin support, so force it to be enabled during the first stage of the compiler-rt bootstrap.
-        "-DCOMPILER_RT_HAS_G_FLAG=ON"
+        (lib.cmakeBool "COMPILER_RT_HAS_G_FLAG" true)
       ]
       ++ [
-        "-DDARWIN_osx_ARCHS=${stdenv.hostPlatform.darwinArch}"
-        "-DDARWIN_osx_BUILTIN_ARCHS=${stdenv.hostPlatform.darwinArch}"
-        "-DSANITIZER_MIN_OSX_VERSION=${stdenv.hostPlatform.darwinMinVersion}"
+        (lib.cmakeFeature "DARWIN_osx_ARCHS" stdenv.hostPlatform.darwinArch)
+        (lib.cmakeFeature "DARWIN_osx_BUILTIN_ARCHS" stdenv.hostPlatform.darwinArch)
+        (lib.cmakeFeature "SANITIZER_MIN_OSX_VERSION" stdenv.hostPlatform.darwinMinVersion)
       ]
       ++ lib.optionals (lib.versionAtLeast release_version "15") [
         # `COMPILER_RT_DEFAULT_TARGET_ONLY` does not apply to Darwin:
         # https://github.com/llvm/llvm-project/blob/27ef42bec80b6c010b7b3729ed0528619521a690/compiler-rt/cmake/base-config-ix.cmake#L153
-        "-DCOMPILER_RT_ENABLE_IOS=OFF"
+        (lib.cmakeBool "COMPILER_RT_ENABLE_IOS" false)
       ]
     )
     ++ lib.optionals (noSanitizers && lib.versionAtLeast release_version "19") [
-      "-DCOMPILER_RT_BUILD_CTX_PROFILE=OFF"
+      (lib.cmakeBool "COMPILER_RT_BUILD_CTX_PROFILE" false)
     ]
     ++ devExtraCmakeFlags;
 
