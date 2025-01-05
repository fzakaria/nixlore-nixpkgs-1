From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] xmlformat: cleanup
Date: Sun, 05 Jan 2025 21:36:27 +0000
Message-ID: <371266.patch.9559fa2a9b50@nixpkgs.nixlore.dev>
In-Reply-To: <371266@nixpkgs.nixlore.dev>
References: <371266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371266/commits/9559fa2a9b503c106e974589e38b296a1de6abfa
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmlformat/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/xm/xmlformat/package.nix b/pkgs/by-name/xm/xmlformat/package.nix
index 57f9f357234a..9e222e510219 100644
--- a/pkgs/by-name/xm/xmlformat/package.nix
+++ b/pkgs/by-name/xm/xmlformat/package.nix
@@ -4,7 +4,8 @@
   fetchFromGitHub,
   perl,
 }:
-stdenv.mkDerivation rec {
+
+stdenv.mkDerivation {
   pname = "xmlformat";
   version = "1.9-unstable-2021-09-15";
 
@@ -16,9 +17,6 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [ perl ];
-  buildPhase = ''
-    patchShebangs ./xmlformat.pl
-  '';
 
   installPhase = ''
     mkdir -p $out/bin
@@ -27,12 +25,12 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Configurable formatter (or 'pretty-printer') for XML documents";
+    homepage = "https://github.com/someth2say/xmlformat";
+    license = lib.licenses.gpl3Only;
     mainProgram = "xmlformat";
     maintainers = with lib.maintainers; [
       gepbird
     ];
-    homepage = "https://github.com/someth2say/xmlformat";
-    license = lib.licenses.gpl3Only;
     platforms = lib.platforms.all;
   };
 }
