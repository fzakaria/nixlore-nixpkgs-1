From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stormlib: 9.23 -> 9.30
Date: Sun, 02 Mar 2025 02:27:18 +0000
Message-ID: <386289.patch.27c022f233e3@nixpkgs.nixlore.dev>
In-Reply-To: <386289@nixpkgs.nixlore.dev>
References: <386289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386289/commits/27c022f233e3a8146ec1a00da3d9ed224dc6f113
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stormlib/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/st/stormlib/package.nix b/pkgs/by-name/st/stormlib/package.nix
index bf5163a8f48a..f7cd1b2b55d5 100644
--- a/pkgs/by-name/st/stormlib/package.nix
+++ b/pkgs/by-name/st/stormlib/package.nix
@@ -1,27 +1,29 @@
 {
   lib,
+  stdenv,
   bzip2,
   cmake,
   darwin,
   fetchFromGitHub,
   libtomcrypt,
-  stdenv,
   zlib,
+  pkg-config,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "stormlib";
-  version = "9.23";
+  version = "9.30";
 
   src = fetchFromGitHub {
     owner = "ladislav-zezula";
     repo = "StormLib";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-8JDMqZ5BWslH4+Mfo5lnWTmD2QDaColwBOLzcuGZciY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gW3jR9XnBo5uEORu12TpGsUMFAS4w5snWPA/bIUt9UY=";
   };
 
   nativeBuildInputs = [
     cmake
+    pkg-config
   ];
 
   buildInputs =
@@ -50,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace CMakeLists.txt \
-      --replace "FRAMEWORK DESTINATION /Library/Frameworks" "FRAMEWORK DESTINATION Library/Frameworks"
+      --replace-fail "FRAMEWORK DESTINATION /Library/Frameworks" "FRAMEWORK DESTINATION Library/Frameworks"
   '';
 
   meta = {
