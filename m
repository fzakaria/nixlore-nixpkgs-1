From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] emojipick: get rid of nested with
Date: Mon, 07 Oct 2024 15:17:06 +0000
Message-ID: <347110.patch.7b492df048a5@nixpkgs.nixlore.dev>
In-Reply-To: <347110@nixpkgs.nixlore.dev>
References: <347110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347110/commits/7b492df048a52901f99e37bc81073f02c335ab38
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/emojipick/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/emojipick/default.nix b/pkgs/applications/misc/emojipick/default.nix
index 42c7bed624a7..9a5f68cfd455 100644
--- a/pkgs/applications/misc/emojipick/default.nix
+++ b/pkgs/applications/misc/emojipick/default.nix
@@ -65,11 +65,12 @@ stdenvNoCC.mkDerivation {
     runHook postInstall
   '';
 
-  meta = with lib; {
-    description = "Get a selection of emojis with dmenu or rofi";
+  meta = {
     homepage = "https://github.com/thingsiplay/emojipick";
-    license = licenses.mit;
-    maintainers = with maintainers; [ alexnortung ];
-    platforms = platforms.linux;
+    description = "Get a selection of emojis with dmenu or rofi";
+    license = lib.licenses.mit;
+    mainProgram = "emojipick";
+    maintainers = with lib.maintainers; [ alexnortung ];
+    platforms = lib.platforms.linux;
   };
 }
