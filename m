From: "Dominic Frye" <github@itsnebula.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] figma: remove overuses of `with lib;`
Date: Thu, 11 Jul 2024 22:32:44 +0000
Message-ID: <326393.patch.8c54ede9e92a@nixpkgs.nixlore.dev>
In-Reply-To: <326393@nixpkgs.nixlore.dev>
References: <326393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326393/commits/8c54ede9e92a1808b8e6c2b1ea2f44bb7a4c37dc
X-GitHub-Login: itsnebulalol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/fi/figma/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fi/figma/package.nix b/pkgs/by-name/fi/figma/package.nix
index 7a16aa99a3e4..7e9434574b1b 100644
--- a/pkgs/by-name/fi/figma/package.nix
+++ b/pkgs/by-name/fi/figma/package.nix
@@ -44,13 +44,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Collaborative application for interface design";
     homepage = "https://figma.com/";
-    license = licenses.unfree;
-    platforms = platforms.darwin;
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    maintainers = with maintainers; [ nebula ];
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ nebula ];
   };
 })
 
