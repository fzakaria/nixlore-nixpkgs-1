From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] openblas: fix formatting
Date: Wed, 22 May 2024 01:45:14 +0000
Message-ID: <313539.patch.1874d07e7496@nixpkgs.nixlore.dev>
In-Reply-To: <313539@nixpkgs.nixlore.dev>
References: <313539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313539/commits/1874d07e7496b46167c91deb2cc452ca6eb5b541
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/openblas/default.nix         | 294 ++++++++++--------
 1 file changed, 165 insertions(+), 129 deletions(-)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index 13e94936dd52..4e0e0022a0d8 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -1,39 +1,49 @@
-{ lib, stdenv, stdenvNoCC, overrideCC, wrapCCWith, fetchFromGitHub, perl, which
-# Most packages depending on openblas expect integer width to match
-# pointer width, but some expect to use 32-bit integers always
-# (for compatibility with reference BLAS).
-, blas64 ? null
-# Multi-threaded applications must not call a threaded OpenBLAS
-# (the only exception is when an application uses OpenMP as its
-# *only* form of multi-threading). See
-#     https://github.com/OpenMathLib/OpenBLAS/wiki/Faq/4bded95e8dc8aadc70ce65267d1093ca7bdefc4c#multi-threaded
-#     https://github.com/OpenMathLib/OpenBLAS/issues/2543
-# This flag builds a single-threaded OpenBLAS using the flags
-# stated in thre.
-, singleThreaded ? false
-, buildPackages
-# Select a specific optimization target (other than the default)
-# See https://github.com/OpenMathLib/OpenBLAS/blob/develop/TargetList.txt
-, target ? null
-# Select whether DYNAMIC_ARCH is enabled or not.
-, dynamicArch ? null
-# enable AVX512 optimized kernels.
-# These kernels have been a source of trouble in the past.
-# Use with caution.
-, enableAVX512 ? false
-, enableStatic ? stdenv.hostPlatform.isStatic
-, enableShared ? !stdenv.hostPlatform.isStatic
-
-# for passthru.tests
-, ceres-solver
-, giac
-, octave
-, opencv
-, python3
-, openmp ? null
+{
+  lib,
+  stdenv,
+  stdenvNoCC,
+  overrideCC,
+  wrapCCWith,
+  fetchFromGitHub,
+  perl,
+  which,
+  # Most packages depending on openblas expect integer width to match
+  # pointer width, but some expect to use 32-bit integers always
+  # (for compatibility with reference BLAS).
+  blas64 ? null,
+  # Multi-threaded applications must not call a threaded OpenBLAS
+  # (the only exception is when an application uses OpenMP as its
+  # *only* form of multi-threading). See
+  #     https://github.com/OpenMathLib/OpenBLAS/wiki/Faq/4bded95e8dc8aadc70ce65267d1093ca7bdefc4c#multi-threaded
+  #     https://github.com/OpenMathLib/OpenBLAS/issues/2543
+  # This flag builds a single-threaded OpenBLAS using the flags
+  # stated in thre.
+  singleThreaded ? false,
+  buildPackages,
+  # Select a specific optimization target (other than the default)
+  # See https://github.com/OpenMathLib/OpenBLAS/blob/develop/TargetList.txt
+  target ? null,
+  # Select whether DYNAMIC_ARCH is enabled or not.
+  dynamicArch ? null,
+  # enable AVX512 optimized kernels.
+  # These kernels have been a source of trouble in the past.
+  # Use with caution.
+  enableAVX512 ? false,
+  enableStatic ? stdenv.hostPlatform.isStatic,
+  enableShared ? !stdenv.hostPlatform.isStatic,
+
+  # for passthru.tests
+  ceres-solver,
+  giac,
+  octave,
+  opencv,
+  python3,
+  openmp ? null,
 }@pkgs:
 
-let blas64_ = blas64; in
+let
+  blas64_ = blas64;
+in
 
 let
   setTarget = x: if target == null then x else target;
@@ -127,39 +137,42 @@ in
 let
   config =
     configs.${pkgs.stdenv.hostPlatform.system}
-    or (throw "unsupported system: ${pkgs.stdenv.hostPlatform.system}");
+      or (throw "unsupported system: ${pkgs.stdenv.hostPlatform.system}");
 
-  mkStdenvNoCC = pkgs: pkgs.stdenvNoCC.override (lib.optionalAttrs (config.DYNAMIC_ARCH) {
-    buildPlatform = lib.removeAttrs pkgs.stdenv.buildPlatform [ "cpuModel" ];
-    hostPlatform = lib.removeAttrs pkgs.stdenv.hostPlatform [ "cpuModel" ];
-    targetPlatform = lib.removeAttrs pkgs.stdenv.targetPlatform [ "cpuModel" ];
-  });
+  mkStdenvNoCC =
+    pkgs:
+    pkgs.stdenvNoCC.override (
+      lib.optionalAttrs (config.DYNAMIC_ARCH) {
+        buildPlatform = lib.removeAttrs pkgs.stdenv.buildPlatform [ "cpuModel" ];
+        hostPlatform = lib.removeAttrs pkgs.stdenv.hostPlatform [ "cpuModel" ];
+        targetPlatform = lib.removeAttrs pkgs.stdenv.targetPlatform [ "cpuModel" ];
+      }
+    );
 
-  mkCC = pkgs: pkgs.stdenv.cc.override {
-    stdenvNoCC = mkStdenvNoCC pkgs;
-  };
+  mkCC = pkgs: pkgs.stdenv.cc.override { stdenvNoCC = mkStdenvNoCC pkgs; };
 
   mkStdenv = pkgs: overrideCC pkgs.stdenv (mkCC pkgs);
 
-  gfortran =
-    wrapCCWith {
-      inherit (buildPackages.gfortran) cc;
-      stdenvNoCC = mkStdenvNoCC buildPackages;
-    };
+  gfortran = wrapCCWith {
+    inherit (buildPackages.gfortran) cc;
+    stdenvNoCC = mkStdenvNoCC buildPackages;
+  };
 in
 
 let
-  blas64 =
-    if blas64_ != null
-      then blas64_
-      else lib.hasPrefix "x86_64" stdenv.hostPlatform.system;
+  blas64 = if blas64_ != null then blas64_ else lib.hasPrefix "x86_64" stdenv.hostPlatform.system;
   # Convert flag values to format OpenBLAS's build expects.
   # `toString` is almost what we need other than bools,
   # which we need to map {true -> 1, false -> 0}
   # (`toString` produces empty string `""` for false instead of `0`)
-  mkMakeFlagValue = val:
-    if !builtins.isBool val then toString val
-    else if val then "1" else "0";
+  mkMakeFlagValue =
+    val:
+    if !builtins.isBool val then
+      toString val
+    else if val then
+      "1"
+    else
+      "0";
   mkMakeFlagsFromConfig = lib.mapAttrsToList (var: val: "${var}=${mkMakeFlagValue val}");
 
   shlibExt = stdenv.hostPlatform.extensions.sharedLibrary;
@@ -169,7 +182,10 @@ in
   pname = "openblas";
   version = "0.3.28";
 
-  outputs = [ "out" "dev" ];
+  outputs = [
+    "out"
+    "dev"
+  ];
 
   src = fetchFromGitHub {
     owner = "OpenMathLib";
@@ -191,18 +207,22 @@ in
   # In either case, OpenBLAS must only be used by trusted code--it is
   # inherently unsuitable for security-conscious applications--so there should
   # be no objection to disabling these hardening measures.
-  hardeningDisable = [
-    # don't modify or move the stack
-    "stackprotector" "pic"
-    # don't alter index arithmetic
-    "strictoverflow"
-    # don't interfere with dynamic target detection
-    "relro" "bindnow"
-  ] ++ lib.optionals stdenv.hostPlatform.isAarch64 [
-    # "__builtin_clear_padding not supported for variable length aggregates"
-    # in aarch64-specific code
-    "trivialautovarinit"
-  ];
+  hardeningDisable =
+    [
+      # don't modify or move the stack
+      "stackprotector"
+      "pic"
+      # don't alter index arithmetic
+      "strictoverflow"
+      # don't interfere with dynamic target detection
+      "relro"
+      "bindnow"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+      # "__builtin_clear_padding not supported for variable length aggregates"
+      # in aarch64-specific code
+      "trivialautovarinit"
+    ];
 
   nativeBuildInputs = [
     perl
@@ -218,74 +238,90 @@ in
 
   enableParallelBuilding = true;
 
-  makeFlags = mkMakeFlagsFromConfig (config // {
-    FC = "${stdenv.cc.targetPrefix}gfortran";
-    CC = "${stdenv.cc.targetPrefix}${if stdenv.cc.isClang then "clang" else "cc"}";
-    PREFIX = placeholder "out";
-    OPENBLAS_INCLUDE_DIR = "${placeholder "dev"}/include";
-    NUM_THREADS = 64;
-    INTERFACE64 = blas64;
-    NO_STATIC = !enableStatic;
-    NO_SHARED = !enableShared;
-    CROSS = stdenv.hostPlatform != stdenv.buildPlatform;
-    HOSTCC = "cc";
-    # Makefile.system only checks defined status
-    # This seems to be a bug in the openblas Makefile:
-    # on x86_64 it expects NO_BINARY_MODE=
-    # but on aarch64 it expects NO_BINARY_MODE=0
-    NO_BINARY_MODE = if stdenv.hostPlatform.isx86_64
-        then toString (stdenv.hostPlatform != stdenv.buildPlatform)
-        else stdenv.hostPlatform != stdenv.buildPlatform;
-    # This disables automatic build job count detection (which honours neither enableParallelBuilding nor NIX_BUILD_CORES)
-    # and uses the main make invocation's job count, falling back to 1 if no parallelism is used.
-    # https://github.com/OpenMathLib/OpenBLAS/blob/v0.3.20/getarch.c#L1781-L1792
-    MAKE_NB_JOBS = 0;
-  } // (lib.optionalAttrs stdenv.cc.isClang {
-    LDFLAGS = "-L${lib.getLib gfortran.cc}/lib"; # contains `libgfortran.so`; building with clang needs this, gcc has it implicit
-  }) // (lib.optionalAttrs singleThreaded {
-    # As described on https://github.com/OpenMathLib/OpenBLAS/wiki/Faq/4bded95e8dc8aadc70ce65267d1093ca7bdefc4c#multi-threaded
-    USE_THREAD = false;
-    USE_LOCKING = true; # available with openblas >= 0.3.7
-    USE_OPENMP = false; # openblas will refuse building with both USE_OPENMP=1 and USE_THREAD=0
-  }));
+  makeFlags = mkMakeFlagsFromConfig (
+    config
+    // {
+      FC = "${stdenv.cc.targetPrefix}gfortran";
+      CC = "${stdenv.cc.targetPrefix}${if stdenv.cc.isClang then "clang" else "cc"}";
+      PREFIX = placeholder "out";
+      OPENBLAS_INCLUDE_DIR = "${placeholder "dev"}/include";
+      NUM_THREADS = 64;
+      INTERFACE64 = blas64;
+      NO_STATIC = !enableStatic;
+      NO_SHARED = !enableShared;
+      CROSS = stdenv.hostPlatform != stdenv.buildPlatform;
+      HOSTCC = "cc";
+      # Makefile.system only checks defined status
+      # This seems to be a bug in the openblas Makefile:
+      # on x86_64 it expects NO_BINARY_MODE=
+      # but on aarch64 it expects NO_BINARY_MODE=0
+      NO_BINARY_MODE =
+        if stdenv.hostPlatform.isx86_64 then
+          toString (stdenv.hostPlatform != stdenv.buildPlatform)
+        else
+          stdenv.hostPlatform != stdenv.buildPlatform;
+      # This disables automatic build job count detection (which honours neither enableParallelBuilding nor NIX_BUILD_CORES)
+      # and uses the main make invocation's job count, falling back to 1 if no parallelism is used.
+      # https://github.com/OpenMathLib/OpenBLAS/blob/v0.3.20/getarch.c#L1781-L1792
+      MAKE_NB_JOBS = 0;
+    }
+    // (lib.optionalAttrs stdenv.cc.isClang {
+      LDFLAGS = "-L${lib.getLib gfortran.cc}/lib"; # contains `libgfortran.so`; building with clang needs this, gcc has it implicit
+    })
+    // (lib.optionalAttrs singleThreaded {
+      # As described on https://github.com/OpenMathLib/OpenBLAS/wiki/Faq/4bded95e8dc8aadc70ce65267d1093ca7bdefc4c#multi-threaded
+      USE_THREAD = false;
+      USE_LOCKING = true; # available with openblas >= 0.3.7
+      USE_OPENMP = false; # openblas will refuse building with both USE_OPENMP=1 and USE_THREAD=0
+    })
+  );
 
   doCheck = true;
   checkTarget = "tests";
 
-  postInstall = ''
-    # Write pkgconfig aliases. Upstream report:
-    # https://github.com/OpenMathLib/OpenBLAS/issues/1740
-    for alias in blas cblas lapack; do
-      cat <<EOF > $out/lib/pkgconfig/$alias.pc
-Name: $alias
-Version: ${version}
-Description: $alias provided by the OpenBLAS package.
-Cflags: -I$dev/include
-Libs: -L$out/lib -lopenblas
-EOF
-    done
-
-    # Setup symlinks for blas / lapack
-  '' + lib.optionalString enableShared ''
-    ln -s $out/lib/libopenblas${shlibExt} $out/lib/libblas${shlibExt}
-    ln -s $out/lib/libopenblas${shlibExt} $out/lib/libcblas${shlibExt}
-    ln -s $out/lib/libopenblas${shlibExt} $out/lib/liblapack${shlibExt}
-    ln -s $out/lib/libopenblas${shlibExt} $out/lib/liblapacke${shlibExt}
-  '' + lib.optionalString (stdenv.hostPlatform.isLinux && enableShared) ''
-    ln -s $out/lib/libopenblas${shlibExt} $out/lib/libblas${shlibExt}.3
-    ln -s $out/lib/libopenblas${shlibExt} $out/lib/libcblas${shlibExt}.3
-    ln -s $out/lib/libopenblas${shlibExt} $out/lib/liblapack${shlibExt}.3
-    ln -s $out/lib/libopenblas${shlibExt} $out/lib/liblapacke${shlibExt}.3
-  '' + lib.optionalString enableStatic ''
-    ln -s $out/lib/libopenblas.a $out/lib/libblas.a
-    ln -s $out/lib/libopenblas.a $out/lib/libcblas.a
-    ln -s $out/lib/libopenblas.a $out/lib/liblapack.a
-    ln -s $out/lib/libopenblas.a $out/lib/liblapacke.a
-  '';
+  postInstall =
+    ''
+          # Write pkgconfig aliases. Upstream report:
+          # https://github.com/OpenMathLib/OpenBLAS/issues/1740
+          for alias in blas cblas lapack; do
+            cat <<EOF > $out/lib/pkgconfig/$alias.pc
+      Name: $alias
+      Version: ${version}
+      Description: $alias provided by the OpenBLAS package.
+      Cflags: -I$dev/include
+      Libs: -L$out/lib -lopenblas
+      EOF
+          done
+
+          # Setup symlinks for blas / lapack
+    ''
+    + lib.optionalString enableShared ''
+      ln -s $out/lib/libopenblas${shlibExt} $out/lib/libblas${shlibExt}
+      ln -s $out/lib/libopenblas${shlibExt} $out/lib/libcblas${shlibExt}
+      ln -s $out/lib/libopenblas${shlibExt} $out/lib/liblapack${shlibExt}
+      ln -s $out/lib/libopenblas${shlibExt} $out/lib/liblapacke${shlibExt}
+    ''
+    + lib.optionalString (stdenv.hostPlatform.isLinux && enableShared) ''
+      ln -s $out/lib/libopenblas${shlibExt} $out/lib/libblas${shlibExt}.3
+      ln -s $out/lib/libopenblas${shlibExt} $out/lib/libcblas${shlibExt}.3
+      ln -s $out/lib/libopenblas${shlibExt} $out/lib/liblapack${shlibExt}.3
+      ln -s $out/lib/libopenblas${shlibExt} $out/lib/liblapacke${shlibExt}.3
+    ''
+    + lib.optionalString enableStatic ''
+      ln -s $out/lib/libopenblas.a $out/lib/libblas.a
+      ln -s $out/lib/libopenblas.a $out/lib/libcblas.a
+      ln -s $out/lib/libopenblas.a $out/lib/liblapack.a
+      ln -s $out/lib/libopenblas.a $out/lib/liblapacke.a
+    '';
 
   passthru.tests = {
     inherit (python3.pkgs) numpy scipy scikit-learn;
-    inherit ceres-solver giac octave opencv;
+    inherit
+      ceres-solver
+      giac
+      octave
+      opencv
+      ;
   };
 
   meta = with lib; {
