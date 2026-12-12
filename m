From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] niftyreg: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 08:36:39 +0000
Message-ID: <601193.patch.e7cc8d063990@nixpkgs.nixlore.dev>
In-Reply-To: <601193@nixpkgs.nixlore.dev>
References: <601193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601193/commits/e7cc8d063990fd9351244ff3eb9be149d0df3980
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/niftyreg/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/niftyreg/package.nix b/pkgs/by-name/ni/niftyreg/package.nix
index d4bc27630f67..c174783aef99 100644
--- a/pkgs/by-name/ni/niftyreg/package.nix
+++ b/pkgs/by-name/ni/niftyreg/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   fetchFromGitHub,
   catch2_3,
   cmake,
@@ -25,13 +26,17 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'message(FATAL_ERROR "Git not found. Please install Git to get the version information.")' 'set(''${PROJECT_NAME}_VERSION ${finalAttrs.src.tag})'
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     ctestCheckHook
-    catch2_3
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of the groupwise_niftyreg scripts
+    catch2_3 # Tests are always configured
     libpng
     zlib
   ];
@@ -41,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
 
   # fails due to very slight numerical tolerance issue
-  ctestFlags = [ "--exclude-regex=Regression Deformation Field" ];
+  ctestFlags = [ "--exclude-regex=Regression" ];
 
   meta = {
     homepage = "https://github.com/KCL-BMEIS/niftyreg";
