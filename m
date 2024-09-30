From: =?utf-8?q?L=C3=A1szl=C3=B3_Vask=C3=B3?= <1771332+vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] simg2img: apply nixfmt
Date: Mon, 30 Sep 2024 17:23:41 +0000
Message-ID: <345554.patch.9d80e3a16bde@nixpkgs.nixlore.dev>
In-Reply-To: <345554@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554/commits/9d80e3a16bdebd442bf0be5eb4dd11cd7aebaa90
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simg2img/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/simg2img/package.nix b/pkgs/by-name/si/simg2img/package.nix
index 2269913ce3c3..da1617ec63f5 100644
--- a/pkgs/by-name/si/simg2img/package.nix
+++ b/pkgs/by-name/si/simg2img/package.nix
@@ -1,4 +1,10 @@
-{ lib, stdenv, fetchFromGitHub, zlib }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  zlib,
+}:
 
 stdenv.mkDerivation rec {
   pname = "simg2img";
@@ -13,13 +19,19 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ zlib ];
 
-  makeFlags = [ "PREFIX=$(out)" "DEP_CXX:=$(CXX)" ];
+  makeFlags = [
+    "PREFIX=$(out)"
+    "DEP_CXX:=$(CXX)"
+  ];
 
   meta = with lib; {
     description = "Tool to convert Android sparse images to raw images";
     homepage = "https://github.com/anestisb/android-simg2img";
     license = licenses.asl20;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ dezgeg arkivm ];
+    maintainers = with maintainers; [
+      dezgeg
+      arkivm
+    ];
   };
 }
