From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Disable emojione on darwin
Date: Fri, 20 Sep 2024 21:05:01 +0000
Message-ID: <343353.patch.442649af86ea@nixpkgs.nixlore.dev>
In-Reply-To: <343353@nixpkgs.nixlore.dev>
References: <343353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343353/commits/442649af86ea86666745e5c4ae36e6e883a4f150
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/emojione/default.nix | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/emojione/default.nix b/pkgs/data/fonts/emojione/default.nix
index 629e46fe7971..acb53ba9e458 100644
--- a/pkgs/data/fonts/emojione/default.nix
+++ b/pkgs/data/fonts/emojione/default.nix
@@ -1,4 +1,14 @@
-{ lib, stdenv, fetchFromGitHub, fetchpatch, inkscape, imagemagick, potrace, svgo, scfbuild }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  inkscape,
+  imagemagick,
+  potrace,
+  svgo,
+  scfbuild,
+}:
 
 stdenv.mkDerivation rec {
   pname = "emojione";
@@ -33,7 +43,13 @@ stdenv.mkDerivation rec {
     export HOME="$NIX_BUILD_ROOT"
   '';
 
-  nativeBuildInputs = [ inkscape imagemagick potrace svgo scfbuild ];
+  nativeBuildInputs = [
+    inkscape
+    imagemagick
+    potrace
+    svgo
+    scfbuild
+  ];
 
   enableParallelBuilding = true;
 
@@ -46,5 +62,6 @@ stdenv.mkDerivation rec {
     homepage = "http://emojione.com/";
     license = licenses.cc-by-40;
     maintainers = with maintainers; [ abbradar ];
+    broken = stdenv.isDarwin;
   };
 }
