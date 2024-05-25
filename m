From: "Ekaagr Chaudharee" <34109419+id-ekaagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dot-cursor: updated default.nix
Date: Sat, 25 May 2024 11:06:05 +0000
Message-ID: <314556.patch.323a0f0aa958@nixpkgs.nixlore.dev>
In-Reply-To: <314556@nixpkgs.nixlore.dev>
References: <314556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314556/commits/323a0f0aa958803751864b65a4f3e0ec4dc64404
X-GitHub-Login: id-ekaagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/dot-cursor/default.nix | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/data/icons/dot-cursor/default.nix b/pkgs/data/icons/dot-cursor/default.nix
index 9918eb953d4a..be5d3dbd9b2f 100644
--- a/pkgs/data/icons/dot-cursor/default.nix
+++ b/pkgs/data/icons/dot-cursor/default.nix
@@ -1,15 +1,17 @@
 { lib
-, stdenv
-, fetchzip
+, stdenvNoCC
+, fetchFromGitHub
 }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "dot-cursor";
   version = "1.4";
 
-  src = fetchzip {
-    url = "https://github.com/id-ekaagr/dot-cursor/releases/download/x/${pname}-${version}.tar.gz";
-    hash = "sha256-VPMt5zuKCyP4b0NosuO+pq0Cvjl9+95vX+NUTazK9Sw=";
+  src = fetchFromGitHub {
+    owner = "id-ekaagr";
+    repo = "dot-cursor";
+    rev = "v${version}";
+    sha256 = "VPMt5zuKCyP4b0NosuO+pq0Cvjl9+95vX+NUTazK9Sw=";
   };
 
   installPhase = ''
@@ -17,12 +19,12 @@ stdenv.mkDerivation rec {
     cp -pr dot-* $out/share/icons/
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Red dot cursor for everything on windows and linux, designed for simplicity and focus.";
     homepage = "https://github.com/id-ekaagr/dot-cursor";
-    license = licenses.gpl3;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
       id-ekaagr
     ];
   };
