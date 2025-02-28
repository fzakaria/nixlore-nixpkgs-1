From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] llvmPackages_20.libc: enable scudo & link Scrt1
Date: Fri, 28 Feb 2025 02:23:03 +0000
Message-ID: <385706.patch.9f9526053a98@nixpkgs.nixlore.dev>
In-Reply-To: <385706@nixpkgs.nixlore.dev>
References: <385706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385706/commits/9f9526053a98e772a123d1015eece437babf1edd
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/libc/default.nix    | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/libc/default.nix b/pkgs/development/compilers/llvm/common/libc/default.nix
index 6e54fef55d9b..ecb70c783431 100644
--- a/pkgs/development/compilers/llvm/common/libc/default.nix
+++ b/pkgs/development/compilers/llvm/common/libc/default.nix
@@ -23,6 +23,7 @@ let
     cp -r ${monorepoSrc}/cmake "$out"
     cp -r ${monorepoSrc}/runtimes "$out"
     cp -r ${monorepoSrc}/llvm "$out"
+    cp -r ${monorepoSrc}/compiler-rt "$out"
     cp -r ${monorepoSrc}/${pname} "$out"
   '');
 in
@@ -60,18 +61,28 @@ stdenv.mkDerivation (finalAttrs: {
     cd ../runtimes
   '';
 
-  postInstall = lib.optionalString (!isFullBuild) ''
-    substituteAll ${./libc-shim.tpl} $out/lib/libc.so
-  '';
+  postInstall =
+    lib.optionalString (!isFullBuild) ''
+      substituteAll ${./libc-shim.tpl} $out/lib/libc.so
+    ''
+    # LLVM libc doesn't recognize static vs dynamic yet.
+    # Treat LLVM libc as a static libc, requires this symlink until upstream fixes it.
+    + lib.optionalString (isFullBuild && stdenv.hostPlatform.isLinux) ''
+      ln $out/lib/crt1.o $out/lib/Scrt1.o
+    '';
 
   libc = if (!isFullBuild) then stdenv.cc.libc else null;
 
   cmakeFlags =
     [
       (lib.cmakeBool "LLVM_LIBC_FULL_BUILD" isFullBuild)
-      (lib.cmakeFeature "LLVM_ENABLE_RUNTIMES" "libc")
+      (lib.cmakeFeature "LLVM_ENABLE_RUNTIMES" "libc;compiler-rt")
       # Tests requires the host to have a libc.
       (lib.cmakeBool "LLVM_INCLUDE_TESTS" (stdenv.cc.libc != null))
+      (lib.cmakeBool "LLVM_LIBC_INCLUDE_SCUDO" true)
+      (lib.cmakeBool "COMPILER_RT_BUILD_SCUDO_STANDALONE_WITH_LLVM_LIBC" true)
+      (lib.cmakeBool "COMPILER_RT_BUILD_GWP_ASAN" false)
+      (lib.cmakeBool "COMPILER_RT_SCUDO_STANDALONE_BUILD_SHARED" false)
     ]
     ++ lib.optional (isFullBuild && stdenv.cc.libc == null) [
       # CMake runs a check to see if the compiler works.
