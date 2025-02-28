From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] llvmPackages_20.libc-full: fix building
Date: Fri, 28 Feb 2025 02:22:59 +0000
Message-ID: <385706.patch.14647cefc084@nixpkgs.nixlore.dev>
In-Reply-To: <385706@nixpkgs.nixlore.dev>
References: <385706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385706/commits/14647cefc084282ea02fb4d5c1b896960533962c
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/libc/default.nix    | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/libc/default.nix b/pkgs/development/compilers/llvm/common/libc/default.nix
index 6ccc7e44ff61..6e54fef55d9b 100644
--- a/pkgs/development/compilers/llvm/common/libc/default.nix
+++ b/pkgs/development/compilers/llvm/common/libc/default.nix
@@ -46,6 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   outputs = [ "out" ] ++ (lib.optional isFullBuild "dev");
 
   postUnpack = lib.optionalString isFullBuild ''
+    chmod +w $sourceRoot/../$pname/utils/hdrgen
     patchShebangs $sourceRoot/../$pname/utils/hdrgen/main.py
     chmod +x $sourceRoot/../$pname/utils/hdrgen/main.py
   '';
@@ -65,10 +66,20 @@ stdenv.mkDerivation (finalAttrs: {
 
   libc = if (!isFullBuild) then stdenv.cc.libc else null;
 
-  cmakeFlags = [
-    (lib.cmakeBool "LLVM_LIBC_FULL_BUILD" isFullBuild)
-    (lib.cmakeFeature "LLVM_ENABLE_RUNTIMES" "libc")
-  ];
+  cmakeFlags =
+    [
+      (lib.cmakeBool "LLVM_LIBC_FULL_BUILD" isFullBuild)
+      (lib.cmakeFeature "LLVM_ENABLE_RUNTIMES" "libc")
+      # Tests requires the host to have a libc.
+      (lib.cmakeBool "LLVM_INCLUDE_TESTS" (stdenv.cc.libc != null))
+    ]
+    ++ lib.optional (isFullBuild && stdenv.cc.libc == null) [
+      # CMake runs a check to see if the compiler works.
+      # This includes including headers which requires a libc.
+      # Skip these checks because a libc cannot be used when one doesn't exist.
+      (lib.cmakeBool "CMAKE_C_COMPILER_WORKS" true)
+      (lib.cmakeBool "CMAKE_CXX_COMPILER_WORKS" true)
+    ];
 
   # For the update script:
   passthru = {
