From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] treewide: don't patch openssl in darwin bootstrap
Date: Sun, 30 Mar 2025 13:18:55 +0000
Message-ID: <394607.patch.0e1e0870d259@nixpkgs.nixlore.dev>
In-Reply-To: <394607@nixpkgs.nixlore.dev>
References: <394607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394607/commits/0e1e0870d259f2a9807aa0a07661037bb81cbc83
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/cctools/package.nix | 4 +++-
 pkgs/by-name/ld/ld64/package.nix    | 6 ++++--
 pkgs/by-name/xa/xar/package.nix     | 5 ++++-
 pkgs/top-level/darwin-packages.nix  | 8 ++++++--
 4 files changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/cc/cctools/package.nix b/pkgs/by-name/cc/cctools/package.nix
index be2e3898cf75..fe0918cb01cd 100644
--- a/pkgs/by-name/cc/cctools/package.nix
+++ b/pkgs/by-name/cc/cctools/package.nix
@@ -18,6 +18,8 @@ let
     stdenv.targetPlatform != stdenv.hostPlatform
   ) "${stdenv.targetPlatform.config}-";
 
+  openssl' = openssl.override { patchPcFiles = false; };
+
   # First version with all the required files
   xnu = fetchFromGitHub {
     name = "xnu-src";
@@ -117,7 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     meson
     ninja
-    openssl
+    openssl'
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/ld/ld64/package.nix b/pkgs/by-name/ld/ld64/package.nix
index 172eaf4eff8f..899803fec972 100644
--- a/pkgs/by-name/ld/ld64/package.nix
+++ b/pkgs/by-name/ld/ld64/package.nix
@@ -29,6 +29,8 @@ let
     libtapi = lib.head libtapi.srcs;
   };
 
+  openssl' = openssl.override { patchPcFiles = false; };
+
   ld64src = lib.escapeShellArg "${otherSrcs.ld64}";
   libtapisrc = lib.escapeShellArg "${otherSrcs.libtapi}";
 
@@ -107,13 +109,13 @@ stdenv.mkDerivation (finalAttrs: {
     darwin.xcodeProjectCheckHook
     meson
     ninja
-    openssl
+    openssl'
     pkg-config
   ];
 
   buildInputs = [
     llvm
-    openssl
+    openssl'
     xar
   ];
 
diff --git a/pkgs/by-name/xa/xar/package.nix b/pkgs/by-name/xa/xar/package.nix
index a89b8104b8f8..4b33f062c9a5 100644
--- a/pkgs/by-name/xa/xar/package.nix
+++ b/pkgs/by-name/xa/xar/package.nix
@@ -29,6 +29,9 @@
   makeWrapper,
   xar,
 }:
+let
+  openssl' = openssl.override { patchPcFiles = false; };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "xar${lib.optionalString (e2fsprogs == null) "-minimal"}";
   version = "501";
@@ -86,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs =
     [
       # NB we use OpenSSL instead of CommonCrypto on Darwin.
-      openssl
+      openssl'
       zlib
       libxml2
       bzip2
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 212ba54e57c4..7ad88c4aeeef 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -185,7 +185,11 @@ makeScopeWithSplicing' {
 
       libunwind = callPackage ../os-specific/darwin/libunwind { };
 
-      sigtool = callPackage ../os-specific/darwin/sigtool { };
+      sigtool = callPackage ../os-specific/darwin/sigtool {
+        openssl = pkgs.openssl.override {
+          patchPcFiles = false;
+        };
+      };
 
       signingUtils = callPackage ../os-specific/darwin/signing-utils { };
 
@@ -262,7 +266,7 @@ makeScopeWithSplicing' {
 
       xcodeProjectCheckHook = pkgs.makeSetupHook {
         name = "xcode-project-check-hook";
-        propagatedBuildInputs = [ pkgs.pkgsBuildHost.openssl ];
+        propagatedBuildInputs = [ (pkgs.pkgsBuildHost.openssl.override { patchPcFiles = false; }) ];
       } ../os-specific/darwin/xcode-project-check-hook/setup-hook.sh;
 
       # Formerly the CF attribute. Use this is you need the open source release.
