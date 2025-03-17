From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pablodraw: remove `with lib;`
Date: Mon, 17 Mar 2025 19:14:29 +0000
Message-ID: <390735.patch.d7e11fa9de77@nixpkgs.nixlore.dev>
In-Reply-To: <390735@nixpkgs.nixlore.dev>
References: <390735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390735/commits/d7e11fa9de779b6291656010fe97880e013baa12
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pablodraw/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pa/pablodraw/package.nix b/pkgs/by-name/pa/pablodraw/package.nix
index aa870aef3c70..33cc3129139e 100644
--- a/pkgs/by-name/pa/pablodraw/package.nix
+++ b/pkgs/by-name/pa/pablodraw/package.nix
@@ -63,16 +63,16 @@ buildDotnetModule rec {
     install -Dm644 Assets/PabloDraw-64.png $out/share/icons/hicolor/64x64/apps/pablodraw.png
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Ansi/Ascii text and RIPscrip vector graphic art editor/viewer with multi-user capabilities";
     homepage = "https://picoe.ca/products/pablodraw";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     mainProgram = "PabloDraw";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       aleksana
       kip93
     ];
-    platforms = platforms.all;
+    platforms = lib.platforms.all;
     broken = stdenv.hostPlatform.isDarwin; # Eto.Platform.Mac64 not found in nugetSource
   };
 }
