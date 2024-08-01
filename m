From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] zchunk: nixfmt-rfc-style
Date: Thu, 01 Aug 2024 02:59:19 +0000
Message-ID: <331432.patch.86df4432f403@nixpkgs.nixlore.dev>
In-Reply-To: <331432@nixpkgs.nixlore.dev>
References: <331432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331432/commits/86df4432f403293805bebb1d8c1a827a28f8723f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zc/zchunk/package.nix | 44 +++++++++++++++++-------------
 1 file changed, 25 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/zc/zchunk/package.nix b/pkgs/by-name/zc/zchunk/package.nix
index dd35961d085f..0e9cfc9904be 100644
--- a/pkgs/by-name/zc/zchunk/package.nix
+++ b/pkgs/by-name/zc/zchunk/package.nix
@@ -1,22 +1,23 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, argp-standalone
-, curl
-, meson
-, ninja
-, pkg-config
-, zstd
+{
+  lib,
+  argp-standalone,
+  curl,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  stdenv,
+  zstd,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "zchunk";
   version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "zchunk";
-    repo = pname;
-    rev = version;
+    repo = "zchunk";
+    rev = finalAttrs.version;
     hash = "sha256-GiZM8Jh+v0US8xr90rySY0Ud3eAAl8UqLi162zDR3qw=";
   };
 
@@ -29,11 +30,16 @@ stdenv.mkDerivation rec {
   buildInputs = [
     curl
     zstd
-  ] ++ lib.optional stdenv.isDarwin argp-standalone;
+  ] ++ lib.optionals stdenv.isDarwin [ argp-standalone ];
+
+  outputs = [
+    "out"
+    "dev"
+    "lib"
+  ];
 
-  outputs = [ "out" "lib" "dev" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/zchunk/zchunk";
     description = "File format designed for highly efficient deltas while maintaining good compression";
     longDescription = ''
@@ -44,8 +50,8 @@ stdenv.mkDerivation rec {
       zchunk files are protected with strong checksums to verify that the file
       you downloaded is, in fact, the file you wanted.
     '';
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ AndersonTorres ];
-    platforms = platforms.unix;
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.unix;
   };
-}
+})
