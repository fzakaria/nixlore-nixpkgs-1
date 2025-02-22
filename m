From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ace-of-penguins: modernize
Date: Sat, 22 Feb 2025 16:53:20 +0000
Message-ID: <384293.patch.0c5a1032173c@nixpkgs.nixlore.dev>
In-Reply-To: <384293@nixpkgs.nixlore.dev>
References: <384293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384293/commits/0c5a1032173c4e8322365455bd452540b3104ab8
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/ace-of-penguins/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ac/ace-of-penguins/package.nix b/pkgs/by-name/ac/ace-of-penguins/package.nix
index 681c425f514e..0fa2cf78c9f8 100644
--- a/pkgs/by-name/ac/ace-of-penguins/package.nix
+++ b/pkgs/by-name/ac/ace-of-penguins/package.nix
@@ -10,12 +10,12 @@
   zlib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ace-of-penguins";
   version = "1.4";
 
   src = fetchurl {
-    url = "http://www.delorie.com/store/ace/ace-${version}.tar.gz";
+    url = "http://www.delorie.com/store/ace/ace-${finalAttrs.version}.tar.gz";
     hash = "sha256-H+47BTOSGkKHPAYj8z2HOgZ7HuxY8scMAUSRRueaTM4=";
   };
 
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
   desktopItems =
     let
       generateItem = gameName: {
-        name = "${pname}-${gameName}";
+        name = "ace-of-penguins-${gameName}";
         exec = "${placeholder "out"}/bin/${gameName}";
         comment = "Ace of Penguins ${gameName} Card Game";
         desktopName = gameName;
@@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
       "thornq"
     ];
 
-  meta = with lib; {
+  meta = {
     homepage = "http://www.delorie.com/store/ace/";
     description = "Solitaire games in X11";
     longDescription = ''
@@ -76,8 +76,8 @@ stdenv.mkDerivation rec {
       minesweeper, pegged, solitaire, taipei (with editor!), and thornq (by
       Martin Thornquist).
     '';
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ ];
+    platforms = lib.platforms.linux;
   };
-}
+})
