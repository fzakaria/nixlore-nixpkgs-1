From: "Nobody_alias_N" <165517462+Nobody-alias-N@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jupp: 40 -> 41
Date: Sat, 01 Feb 2025 22:40:42 +0000
Message-ID: <378678.patch.9d336fde19e8@nixpkgs.nixlore.dev>
In-Reply-To: <378678@nixpkgs.nixlore.dev>
References: <378678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378678/commits/9d336fde19e854b8c60cdd9d3ef2ca9c4f4cd883
X-GitHub-Login: Nobody-alias-N
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/jupp/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ju/jupp/package.nix b/pkgs/by-name/ju/jupp/package.nix
index 7ef4c878658e..908eea9d6102 100644
--- a/pkgs/by-name/ju/jupp/package.nix
+++ b/pkgs/by-name/ju/jupp/package.nix
@@ -8,15 +8,15 @@
 
 stdenv.mkDerivation rec {
   pname = "jupp";
-  version = "40";
+  version = "41";
   srcName = "joe-3.1${pname}${version}";
 
   src = fetchurl {
     urls = [
       "https://www.mirbsd.org/MirOS/dist/jupp/${srcName}.tgz"
-      "https://pub.allbsd.org/MirOS/dist/jupp/${srcName}.tgz"
+      "https://mbsd.evolvis.org/MirOS/dist/jupp/${srcName}.tgz"
     ];
-    sha256 = "S+1DnN5/K+KU6W5J7z6RPqkPvl6RTbiIQD46J+gDWxo=";
+    hash = "sha256-e7jqivUZvv7/+T7DyeMhCNfyuDIWybx7Aa71CYhhyC8=";
   };
 
   preConfigure = "chmod +x ./configure";
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     "--enable-termidx"
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "http://www.mirbsd.org/jupp.htm";
     downloadPage = "https://www.mirbsd.org/MirOS/dist/jupp/";
     description = "Portable fork of Joe's editor";
@@ -46,8 +46,8 @@ stdenv.mkDerivation rec {
       and has a lot of bugs fixed. It is based upon an older version of joe
       because these behave better overall.
     '';
-    license = licenses.gpl1Only;
-    maintainers = with maintainers; [ AndersonTorres ];
-    platforms = with platforms; unix;
+    license = lib.licenses.gpl1Only;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = with lib.platforms; unix;
   };
 }
