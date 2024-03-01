From: "RoseHobgoblin" <earlofmagadan@Protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Followed instructions from PR
Date: Fri, 01 Mar 2024 02:20:24 +0000
Message-ID: <292478.patch.66a244df2b26@nixpkgs.nixlore.dev>
In-Reply-To: <292478@nixpkgs.nixlore.dev>
References: <292478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292478/commits/66a244df2b26788b3509362673acff68301afc4c
X-GitHub-Login: RoseHobgoblin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-rose-pine/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-rose-pine/package.nix b/pkgs/by-name/fc/fcitx5-rose-pine/package.nix
index 0d2db5bff5bd..05105a97b706 100644
--- a/pkgs/by-name/fc/fcitx5-rose-pine/package.nix
+++ b/pkgs/by-name/fc/fcitx5-rose-pine/package.nix
@@ -3,15 +3,15 @@
 , lib
 }:
 
-stdenvNoCC.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation {
   pname = "fcitx5-rose-pine";
-  version = "unstable-2024-03-01";
-
+  version = "0-unstable-2024-03-01";
+  
   src = fetchFromGitHub {
     owner = "rose-pine";
     repo = "fcitx5";
     rev = "148de09929c2e2f948376bb23bc25d72006403bc";
-    sha256 = "0gywb8ykb2j3zyr20w1mc3f5xfw2aw4v9b821d55w36ja753k52a";
+    hash = "0gywb8ykb2j3zyr20w1mc3f5xfw2aw4v9b821d55w36ja753k52a";
   };
 
   installPhase = ''
@@ -21,13 +21,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     cp -rv rose-pine* $out/share/fcitx5/themes/
 
     runHook postInstall
-
   '';
 
-  meta = with lib; {
+
+  meta = {
     description = "Fcitx5 themes based on Rosé Pine";
     homepage = "https://github.com/rose-pine/fcitx5";
-    maintainers = with maintainers; [ RoseHobgoblin ];
-    platforms = platforms.all;
+    maintainers = with lib.maintainers; [ RoseHobgoblin ];
+    platforms = lib.platforms.all;
   };
-})
+}
