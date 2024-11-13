From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] picom: remove `with lib;` order `meta` attrs
Date: Wed, 13 Nov 2024 08:20:05 +0000
Message-ID: <355617.patch.678793e1b593@nixpkgs.nixlore.dev>
In-Reply-To: <355617@nixpkgs.nixlore.dev>
References: <355617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355617/commits/678793e1b59372baeeb1f38ae807f4ce6f84b665
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picom/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pi/picom/package.nix b/pkgs/by-name/pi/picom/package.nix
index 8a147d53a5a0..1e07ef86231f 100644
--- a/pkgs/by-name/pi/picom/package.nix
+++ b/pkgs/by-name/pi/picom/package.nix
@@ -112,8 +112,9 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Fork of XCompMgr, a sample compositing manager for X servers";
+    license = lib.licenses.mit;
     longDescription = ''
       A fork of XCompMgr, which is a sample compositing manager for X
       servers supporting the XFIXES, DAMAGE, RENDER, and COMPOSITE
@@ -128,15 +129,14 @@ stdenv.mkDerivation (finalAttrs: {
       For gdb to find the source files, you need to run gdb in the bin directory
       of picom package in the nix store.
     '';
-    license = licenses.mit;
     homepage = "https://github.com/yshui/picom";
-    maintainers = with maintainers; [
+    mainProgram = "picom";
+    maintainers = with lib.maintainers; [
       ertes
       gepbird
-      twey
       thiagokokada
+      twey
     ];
-    platforms = platforms.linux;
-    mainProgram = "picom";
+    platforms = lib.platforms.linux;
   };
 })
