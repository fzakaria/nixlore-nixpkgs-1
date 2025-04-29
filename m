From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtypist: 2.9.5 -> 2.10.1
Date: Tue, 29 Apr 2025 14:26:23 +0000
Message-ID: <402836.patch.58ed20b9c745@nixpkgs.nixlore.dev>
In-Reply-To: <402836@nixpkgs.nixlore.dev>
References: <402836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402836/commits/58ed20b9c74542f4bf733b010486dbc036add88f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtypist/package.nix | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/gt/gtypist/package.nix b/pkgs/by-name/gt/gtypist/package.nix
index 59628e7a64d5..e1ee7c369730 100644
--- a/pkgs/by-name/gt/gtypist/package.nix
+++ b/pkgs/by-name/gt/gtypist/package.nix
@@ -9,18 +9,19 @@
   fortune,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gtypist";
-  version = "2.9.5";
+  version = "2.10.1";
 
   src = fetchurl {
-    url = "mirror://gnu/gtypist/gtypist-${version}.tar.xz";
-    sha256 = "0xzrkkmj0b1dw3yr0m9hml2y634cc4h61im6zwcq57s7285z8fn1";
+    url = "mirror://gnu/gtypist/gtypist-${finalAttrs.version}.tar.xz";
+    hash = "sha256-ymGAVOkfHtXvBD/MQ1ALutcByVnDGETUaI/yKEmsJS0=";
   };
 
-  CFLAGS = "-std=gnu89";
+  CFLAGS = "-std=gnu99";
 
   nativeBuildInputs = [ makeWrapper ];
+
   buildInputs = [
     ncurses
     perl
@@ -32,11 +33,11 @@ stdenv.mkDerivation rec {
       --prefix PATH : "${fortune}/bin" \
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://www.gnu.org/software/gtypist";
     description = "Universal typing tutor";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ pSub ];
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ pSub ];
   };
-}
+})
