From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jazz2: sort and enable strictDeps
Date: Tue, 20 May 2025 17:38:04 +0000
Message-ID: <409133.patch.f0bee9da80d0@nixpkgs.nixlore.dev>
In-Reply-To: <409133@nixpkgs.nixlore.dev>
References: <409133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409133/commits/f0bee9da80d0a461df1ddac9c7cc3bef2681bbe0
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jazz2/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ja/jazz2/package.nix b/pkgs/by-name/ja/jazz2/package.nix
index f3520349b13a..d7781911b0f5 100644
--- a/pkgs/by-name/ja/jazz2/package.nix
+++ b/pkgs/by-name/ja/jazz2/package.nix
@@ -1,18 +1,18 @@
 {
-  lib,
-  stdenv,
-  fetchFromGitHub,
   cmake,
-  jazz2-content,
   curl,
+  fetchFromGitHub,
+  gitUpdater,
+  jazz2-content,
+  lib,
+  libGL,
   libopenmpt,
   libvorbis,
   openal,
   SDL2,
-  libGL,
-  zlib,
+  stdenv,
   versionCheckHook,
-  gitUpdater,
+  zlib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -28,6 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [ ./nocontent.patch ];
 
+  strictDeps = true;
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     curl
@@ -40,8 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    (lib.cmakeFeature "LIBOPENMPT_INCLUDE_DIR" "${lib.getDev libopenmpt}/include/libopenmpt")
     (lib.cmakeBool "NCINE_DOWNLOAD_DEPENDENCIES" false)
+    (lib.cmakeFeature "LIBOPENMPT_INCLUDE_DIR" "${lib.getDev libopenmpt}/include/libopenmpt")
     (lib.cmakeFeature "NCINE_OVERRIDE_CONTENT_PATH" "${jazz2-content}")
   ];
 
