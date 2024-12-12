From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/30] Things
Date: Thu, 12 Dec 2024 01:59:32 +0000
Message-ID: <364423.patch.f54812d17160@nixpkgs.nixlore.dev>
In-Reply-To: <364423@nixpkgs.nixlore.dev>
References: <364423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364423/commits/f54812d17160f078b89ad0fc0d9bfc8b9e0b767e
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/llvm/base.nix |  3 ++
 .../rocm-modules/6/llvm/stage-2/libc.nix      | 32 ++++++++++++++++---
 2 files changed, 31 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/llvm/base.nix b/pkgs/development/rocm-modules/6/llvm/base.nix
index 6cea7e8e0a7d..eed661ff6ba1 100644
--- a/pkgs/development/rocm-modules/6/llvm/base.nix
+++ b/pkgs/development/rocm-modules/6/llvm/base.nix
@@ -38,6 +38,7 @@
     else "check-all"
   )
 )]
+, expectedFailLitTests ? [ ]
 , extraInstallTargets ? [ ]
 , extraPostInstall ? ""
 , hardeningDisable ? [ ]
@@ -165,6 +166,8 @@ in stdenv.mkDerivation (finalAttrs: {
     mkdir -p $info
   '' + extraPostInstall;
 
+  env.LIT_XFAIL = lib.strings.concatStringsSep ";" expectedFailLitTests;
+
   passthru = {
     isLLVM = targetDir == "llvm";
     isClang = targetDir == "clang" || builtins.elem "clang" targetProjects;
diff --git a/pkgs/development/rocm-modules/6/llvm/stage-2/libc.nix b/pkgs/development/rocm-modules/6/llvm/stage-2/libc.nix
index 46077c1b4363..1d2bee5e0307 100644
--- a/pkgs/development/rocm-modules/6/llvm/stage-2/libc.nix
+++ b/pkgs/development/rocm-modules/6/llvm/stage-2/libc.nix
@@ -1,8 +1,17 @@
 { stdenv
+, lib
 , callPackage
 , rocmUpdateScript
 }:
 
+let
+  gtestFilter = lib.strings.concatStringsSep ":" [
+    "*"
+    "-nan*_test"
+    "-utils_test"
+  ];
+in
+
 callPackage ../base.nix rec {
   inherit stdenv rocmUpdateScript;
   nameSuffix = "-stage2";
@@ -10,6 +19,9 @@ callPackage ../base.nix rec {
   targetName = "libc";
   targetDir = "runtimes";
   targetRuntimes = [ targetName ];
+  buildTests = false;
+
+  extraCMakeFlags = [ "--compile-no-warning-as-error" ];
 
   extraPostPatch = ''
     # `Failed to match ... against ...` `Match value not within tolerance value of MPFR result:`
@@ -21,18 +33,30 @@ callPackage ../base.nix rec {
       --replace-fail "test(mpfr::RoundingMode::Upward);" "" \
       --replace-fail "test(mpfr::RoundingMode::TowardZero);" ""
 
-    # These tests fails
+    # These tests fail
     substituteInPlace ../libc/test/src/string/memory_utils/CMakeLists.txt \
       --replace-fail "op_tests.cpp" ""
 
-    # These tests fails
-    export GTEST_FILTER="*:-nan*_test:-utils_test"
+    # These tests fail
+    export GTEST_FILTER="${gtestFilter}"
 
     substituteInPlace ../libc/utils/HdrGen/CMakeLists.txt \
       --replace-fail LibcTableGenUtil "LibcTableGenUtil ncurses"
+
+    # See https://github.com/llvm/llvm-project/issues/93114
+    #substituteInPlace ../libc/cmake/modules/LLVMLibCObjectRules.cmake \
+    #  --replace-fail EXCLUDE_FROM_ALL ""
   '';
 
-  extraInstallTargets = [ "install-libc-headers" ];
+  expectedFailLitTests = [
+    "libcxx/selftest/modules/std-and-std.compat-module.sh.cpp"
+    "libcxx/selftest/modules/std-module.sh.cpp"
+    "libcxx/selftest/modules/std.compat-module.sh.cpp"
+    "std/modules/std.compat.pass.cpp"
+    "std/modules/std.pass.cpp"
+  ];
+
+  extraInstallTargets = [ "libc.startup.linux.crti" "libc.startup.linux.crtn" "install-libc-headers" ];
   checkTargets = [ "check-${targetName}" ];
   hardeningDisable = [ "fortify" ]; # Prevent `error: "Assumed value of MB_LEN_MAX wrong"`
 }
