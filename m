From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] gromit-mpx: remove with lib
Date: Sun, 05 Jan 2025 09:01:09 +0000
Message-ID: <371087.patch.e3deb787db61@nixpkgs.nixlore.dev>
In-Reply-To: <371087@nixpkgs.nixlore.dev>
References: <371087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371087/commits/e3deb787db6156ef7e73d585ac633c761db487b6
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gromit-mpx/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/gromit-mpx/package.nix b/pkgs/by-name/gr/gromit-mpx/package.nix
index 48c2e0aead13..612dc80fc72f 100644
--- a/pkgs/by-name/gr/gromit-mpx/package.nix
+++ b/pkgs/by-name/gr/gromit-mpx/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     lz4
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Desktop annotation tool";
     longDescription = ''
       Gromit-MPX (GRaphics Over MIscellaneous Things) is a small tool
@@ -59,12 +59,12 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://github.com/bk138/gromit-mpx";
     changelog = "https://github.com/bk138/gromit-mpx/blob/${finalAttrs.version}/NEWS.md";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       pjones
       gepbird
     ];
-    platforms = platforms.linux;
-    license = licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl2Plus;
     mainProgram = "gromit-mpx";
   };
 })
