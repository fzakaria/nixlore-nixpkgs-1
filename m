From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] zig: use cpu model from target platform
Date: Wed, 22 May 2024 01:45:09 +0000
Message-ID: <313539.patch.4d992747d34e@nixpkgs.nixlore.dev>
In-Reply-To: <313539@nixpkgs.nixlore.dev>
References: <313539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313539/commits/4d992747d34ec5db782e2870d6185caa75592b8b
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/0.10/default.nix | 3 ++-
 pkgs/development/compilers/zig/0.10/hook.nix    | 9 +++++++--
 pkgs/development/compilers/zig/0.11/default.nix | 3 ++-
 pkgs/development/compilers/zig/0.11/hook.nix    | 9 +++++++--
 pkgs/development/compilers/zig/0.12/default.nix | 3 ++-
 pkgs/development/compilers/zig/0.12/hook.nix    | 9 +++++++--
 pkgs/development/compilers/zig/0.9/default.nix  | 3 ++-
 pkgs/development/compilers/zig/0.9/hook.nix     | 9 +++++++--
 pkgs/development/compilers/zig/hook.nix         | 3 ++-
 9 files changed, 38 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/compilers/zig/0.10/default.nix b/pkgs/development/compilers/zig/0.10/default.nix
index 5c01521f08fd..9f2f84989c97 100644
--- a/pkgs/development/compilers/zig/0.10/default.nix
+++ b/pkgs/development/compilers/zig/0.10/default.nix
@@ -9,6 +9,7 @@
   stdenv,
   testers,
   zlib,
+  targetPlatform,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -55,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     # always link against static build of LLVM
     (lib.cmakeBool "ZIG_STATIC_LLVM" true)
     # ensure determinism in the compiler build
-    (lib.cmakeFeature "ZIG_TARGET_MCPU" "baseline")
+    (lib.cmakeFeature "ZIG_TARGET_MCPU" targetPlatform.cpuModel.zig)
   ];
 
   env.ZIG_GLOBAL_CACHE_DIR = "$TMPDIR/zig-cache";
diff --git a/pkgs/development/compilers/zig/0.10/hook.nix b/pkgs/development/compilers/zig/0.10/hook.nix
index aec36a2c0a82..20af9ec2a8a8 100644
--- a/pkgs/development/compilers/zig/0.10/hook.nix
+++ b/pkgs/development/compilers/zig/0.10/hook.nix
@@ -1,4 +1,9 @@
-{ makeSetupHook, zig }:
+{
+  lib,
+  makeSetupHook,
+  zig,
+  targetPlatform,
+}:
 
 makeSetupHook {
   name = "zig-hook";
@@ -27,7 +32,7 @@ makeSetupHook {
     # https://github.com/ziglang/zig/issues/14281#issuecomment-1624220653
 
     zig_default_flags = [
-      "-Dcpu=baseline"
+      "-Dcpu=${targetPlatform.cpuModel.zig}"
       "-Drelease-safe=true"
     ];
   };
diff --git a/pkgs/development/compilers/zig/0.11/default.nix b/pkgs/development/compilers/zig/0.11/default.nix
index 91e753dbf0fe..ddf89fc0df23 100644
--- a/pkgs/development/compilers/zig/0.11/default.nix
+++ b/pkgs/development/compilers/zig/0.11/default.nix
@@ -9,6 +9,7 @@
   stdenv,
   testers,
   zlib,
+  targetPlatform,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -47,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     # file RPATH_CHANGE could not write new RPATH
     (lib.cmakeBool "CMAKE_SKIP_BUILD_RPATH" true)
     # ensure determinism in the compiler build
-    (lib.cmakeFeature "ZIG_TARGET_MCPU" "baseline")
+    (lib.cmakeFeature "ZIG_TARGET_MCPU" targetPlatform.cpuModel.zig)
     # always link against static build of LLVM
     (lib.cmakeBool "ZIG_STATIC_LLVM" true)
   ];
diff --git a/pkgs/development/compilers/zig/0.11/hook.nix b/pkgs/development/compilers/zig/0.11/hook.nix
index 399b3889a226..c841dfcd8ecd 100644
--- a/pkgs/development/compilers/zig/0.11/hook.nix
+++ b/pkgs/development/compilers/zig/0.11/hook.nix
@@ -1,4 +1,9 @@
-{ makeSetupHook, zig }:
+{
+  lib,
+  makeSetupHook,
+  zig,
+  targetPlatform,
+}:
 
 makeSetupHook {
   name = "zig-hook";
@@ -27,7 +32,7 @@ makeSetupHook {
     # https://github.com/ziglang/zig/issues/14281#issuecomment-1624220653
 
     zig_default_flags = [
-      "-Dcpu=baseline"
+      "-Dcpu=${targetPlatform.cpuModel.zig}"
       "-Doptimize=ReleaseSafe"
     ];
   };
diff --git a/pkgs/development/compilers/zig/0.12/default.nix b/pkgs/development/compilers/zig/0.12/default.nix
index f359140df234..ebe50a3441ac 100644
--- a/pkgs/development/compilers/zig/0.12/default.nix
+++ b/pkgs/development/compilers/zig/0.12/default.nix
@@ -9,6 +9,7 @@
   stdenv,
   testers,
   zlib,
+  targetPlatform,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -57,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     # file RPATH_CHANGE could not write new RPATH
     (lib.cmakeBool "CMAKE_SKIP_BUILD_RPATH" true)
     # ensure determinism in the compiler build
-    (lib.cmakeFeature "ZIG_TARGET_MCPU" "baseline")
+    (lib.cmakeFeature "ZIG_TARGET_MCPU" targetPlatform.cpuModel.zig)
     # always link against static build of LLVM
     (lib.cmakeBool "ZIG_STATIC_LLVM" true)
   ];
diff --git a/pkgs/development/compilers/zig/0.12/hook.nix b/pkgs/development/compilers/zig/0.12/hook.nix
index 1f920af318be..5033cbe9e433 100644
--- a/pkgs/development/compilers/zig/0.12/hook.nix
+++ b/pkgs/development/compilers/zig/0.12/hook.nix
@@ -1,4 +1,9 @@
-{ makeSetupHook, zig }:
+{
+  lib,
+  makeSetupHook,
+  zig,
+  targetPlatform,
+}:
 
 makeSetupHook {
   name = "zig-hook";
@@ -27,7 +32,7 @@ makeSetupHook {
     # https://github.com/ziglang/zig/issues/14281#issuecomment-1624220653
 
     zig_default_flags = [
-      "-Dcpu=baseline"
+      "-Dcpu=${targetPlatform.cpuModel.zig}"
       "--release=safe"
     ];
   };
diff --git a/pkgs/development/compilers/zig/0.9/default.nix b/pkgs/development/compilers/zig/0.9/default.nix
index 72e05c879a59..39bdce87f49c 100644
--- a/pkgs/development/compilers/zig/0.9/default.nix
+++ b/pkgs/development/compilers/zig/0.9/default.nix
@@ -9,6 +9,7 @@
   stdenv,
   testers,
   zlib,
+  targetPlatform,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -49,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     # file RPATH_CHANGE could not write new RPATH
     (lib.cmakeBool "CMAKE_SKIP_BUILD_RPATH" true)
     # ensure determinism in the compiler build
-    (lib.cmakeFeature "ZIG_TARGET_MCPU" "baseline")
+    (lib.cmakeFeature "ZIG_TARGET_MCPU" targetPlatform.cpuModel.zig)
   ];
 
   env.ZIG_GLOBAL_CACHE_DIR = "$TMPDIR/zig-cache";
diff --git a/pkgs/development/compilers/zig/0.9/hook.nix b/pkgs/development/compilers/zig/0.9/hook.nix
index aec36a2c0a82..20af9ec2a8a8 100644
--- a/pkgs/development/compilers/zig/0.9/hook.nix
+++ b/pkgs/development/compilers/zig/0.9/hook.nix
@@ -1,4 +1,9 @@
-{ makeSetupHook, zig }:
+{
+  lib,
+  makeSetupHook,
+  zig,
+  targetPlatform,
+}:
 
 makeSetupHook {
   name = "zig-hook";
@@ -27,7 +32,7 @@ makeSetupHook {
     # https://github.com/ziglang/zig/issues/14281#issuecomment-1624220653
 
     zig_default_flags = [
-      "-Dcpu=baseline"
+      "-Dcpu=${targetPlatform.cpuModel.zig}"
       "-Drelease-safe=true"
     ];
   };
diff --git a/pkgs/development/compilers/zig/hook.nix b/pkgs/development/compilers/zig/hook.nix
index 67cfac263a75..83be64acde31 100644
--- a/pkgs/development/compilers/zig/hook.nix
+++ b/pkgs/development/compilers/zig/hook.nix
@@ -1,6 +1,7 @@
 { lib
 , makeSetupHook
 , zig
+, targetPlatform
 }:
 
 makeSetupHook {
@@ -39,7 +40,7 @@ makeSetupHook {
           else
             "-Drelease-safe=true";
       in
-      [ "-Dcpu=baseline" releaseType ];
+      [ "-Dcpu=${targetPlatform.cpuModel.zig}" releaseType ];
   };
 
   passthru = { inherit zig; };
