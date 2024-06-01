From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] iina: remove `with lib;` from meta
Date: Sat, 01 Jun 2024 22:40:16 +0000
Message-ID: <316529.patch.ff3bced431be@nixpkgs.nixlore.dev>
In-Reply-To: <316529@nixpkgs.nixlore.dev>
References: <316529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316529/commits/ff3bced431be3fddbe3514320430de0e0df68a85
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ii/iina/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ii/iina/package.nix b/pkgs/by-name/ii/iina/package.nix
index d1ca49d94ed6..726c28f7d892 100644
--- a/pkgs/by-name/ii/iina/package.nix
+++ b/pkgs/by-name/ii/iina/package.nix
@@ -26,13 +26,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
-  meta = with lib; {
+  meta = {
     description = "The modern media player for macOS";
     homepage = "https://iina.io/";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ arkivm donteatoreo stepbrobd ];
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ arkivm donteatoreo stepbrobd ];
     mainProgram = "iina";
-    platforms = platforms.darwin;
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 })
