From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] libcdio: remove with lib;
Date: Tue, 25 Mar 2025 17:04:39 +0000
Message-ID: <393134.patch.afd32df18c02@nixpkgs.nixlore.dev>
In-Reply-To: <393134@nixpkgs.nixlore.dev>
References: <393134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393134/commits/afd32df18c0254b63177bcfa15c9b617a12c72df
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcdio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libcdio/package.nix b/pkgs/by-name/li/libcdio/package.nix
index 800157109f04..73f1f6de7667 100644
--- a/pkgs/by-name/li/libcdio/package.nix
+++ b/pkgs/by-name/li/libcdio/package.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Library for OS-independent CD-ROM and CD image access";
     longDescription = ''
       GNU libcdio is a library for OS-independent CD-ROM and
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
       programs such as an audio CD player and an extractor.
     '';
     homepage = "https://www.gnu.org/software/libcdio/";
-    license = licenses.gpl2Plus;
+    license = lib.licenses.gpl2Plus;
     pkgConfigModules = [
       "libcdio"
       "libcdio++"
@@ -89,6 +89,6 @@ stdenv.mkDerivation (finalAttrs: {
       "libiso9660++"
       "libudf"
     ];
-    platforms = platforms.unix;
+    platforms = lib.platforms.unix;
   };
 })
