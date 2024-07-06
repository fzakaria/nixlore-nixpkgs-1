From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] imageworsener: fetch source from GitHub
Date: Sat, 06 Jul 2024 18:49:32 +0000
Message-ID: <325095.patch.db313ef39f4e@nixpkgs.nixlore.dev>
In-Reply-To: <325095@nixpkgs.nixlore.dev>
References: <325095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325095/commits/db313ef39f4e90f50a9d66b0211c78248267ab5c
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imageworsener/package.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/im/imageworsener/package.nix b/pkgs/by-name/im/imageworsener/package.nix
index 78fb80a70e4d..dc20823ec73f 100644
--- a/pkgs/by-name/im/imageworsener/package.nix
+++ b/pkgs/by-name/im/imageworsener/package.nix
@@ -1,20 +1,24 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  autoreconfHook,
   zlib,
   libpng,
   libjpeg,
   libwebp,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "imageworsener";
   version = "1.3.5";
 
-  src = fetchurl {
-    url = "https://entropymine.com/${finalAttrs.pname}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-p/u2XFreZ9nrwy5SxYmIpPmGuswAjJAh/ja1mEZtXI0=";
+  src = fetchFromGitHub {
+    owner = "jsummers";
+    repo = finalAttrs.pname;
+    rev = finalAttrs.version;
+    hash = "sha256-1f5x8Ph994Kkjo38NudXL+UF0fpR8BmZfaGPxc8RENU=";
   };
 
   postPatch = ''
@@ -26,6 +30,8 @@ stdenv.mkDerivation (finalAttrs: {
     cp readme.txt technical.txt $out/share/doc/imageworsener
   '';
 
+  nativeBuildInputs = [ autoreconfHook ];
+
   buildInputs = [
     zlib
     libpng
@@ -41,6 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   __structuredAttrs = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Raster image scaling and processing utility";
     longDescription = ''
@@ -51,7 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
       fast or memory-efficient as some utilities, but it’s very accurate.
     '';
     homepage = "https://entropymine.com/imageworsener/";
-    changelog = "https://github.com/jsummers/${finalAttrs.pname}/blob/${finalAttrs.version}/changelog.txt";
+    changelog = "${finalAttrs.src.meta.homepage}/blob/${finalAttrs.src.rev}/changelog.txt";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
     license = lib.licenses.mit;
     maintainers = [
       lib.maintainers.emily
