From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/30] hi
Date: Thu, 12 Dec 2024 01:59:15 +0000
Message-ID: <364423.patch.767ffedb9e26@nixpkgs.nixlore.dev>
In-Reply-To: <364423@nixpkgs.nixlore.dev>
References: <364423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364423/commits/767ffedb9e26de244a285d5e9b02e726169d5b30
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/llvm/base.nix         | 4 ++++
 pkgs/development/rocm-modules/6/llvm/stage-2/libc.nix | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/pkgs/development/rocm-modules/6/llvm/base.nix b/pkgs/development/rocm-modules/6/llvm/base.nix
index 96b8efd06df7..4e30fe85971a 100644
--- a/pkgs/development/rocm-modules/6/llvm/base.nix
+++ b/pkgs/development/rocm-modules/6/llvm/base.nix
@@ -38,6 +38,7 @@
     else "check-all"
   )
 )]
+, extraInstallTargets ? [ ]
 , extraPostInstall ? ""
 , hardeningDisable ? [ ]
 , requiredSystemFeatures ? [ ]
@@ -119,6 +120,7 @@ in stdenv.mkDerivation (finalAttrs: {
   ] ++ lib.optionals (targetDir == "runtimes") [
     # https://github.com/llvm/llvm-project/issues/98440
     "-DCXX_SUPPORTS_NOSTDLIBXX_FLAG=OFF"
+    "-DLLVM_LIBC_FULL_BUILD=ON"
   ] ++ lib.optionals finalAttrs.passthru.isLLVM [
     "-DLLVM_INSTALL_UTILS=ON"
     "-DLLVM_INSTALL_GTEST=ON"
@@ -141,6 +143,8 @@ in stdenv.mkDerivation (finalAttrs: {
     chmod -R u+w .
   '';
 
+  installTargets = lib.concatStringsSep " " ([ "install" ] ++ extraInstallTargets);
+
   postPatch = ''
     cd ${targetDir}
   '' + lib.optionalString finalAttrs.passthru.isLLVM ''
diff --git a/pkgs/development/rocm-modules/6/llvm/stage-2/libc.nix b/pkgs/development/rocm-modules/6/llvm/stage-2/libc.nix
index 9f6f9b30ad81..46077c1b4363 100644
--- a/pkgs/development/rocm-modules/6/llvm/stage-2/libc.nix
+++ b/pkgs/development/rocm-modules/6/llvm/stage-2/libc.nix
@@ -27,8 +27,12 @@ callPackage ../base.nix rec {
 
     # These tests fails
     export GTEST_FILTER="*:-nan*_test:-utils_test"
+
+    substituteInPlace ../libc/utils/HdrGen/CMakeLists.txt \
+      --replace-fail LibcTableGenUtil "LibcTableGenUtil ncurses"
   '';
 
+  extraInstallTargets = [ "install-libc-headers" ];
   checkTargets = [ "check-${targetName}" ];
   hardeningDisable = [ "fortify" ]; # Prevent `error: "Assumed value of MB_LEN_MAX wrong"`
 }
