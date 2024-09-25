From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] veracrypt: remove `with lib;`, add myself as maintainer
Date: Wed, 25 Sep 2024 17:49:05 +0000
Message-ID: <344488.patch.ef7956291fd5@nixpkgs.nixlore.dev>
In-Reply-To: <344488@nixpkgs.nixlore.dev>
References: <344488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344488/commits/ef7956291fd5ca30f7d5fdf66c1012e7ff1efb4b
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/veracrypt/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ve/veracrypt/package.nix b/pkgs/by-name/ve/veracrypt/package.nix
index 87b1d5a9025e..192ef1832726 100644
--- a/pkgs/by-name/ve/veracrypt/package.nix
+++ b/pkgs/by-name/ve/veracrypt/package.nix
@@ -65,14 +65,17 @@ stdenv.mkDerivation (finalAttrs: {
       --replace "Icon=veracrypt" "Icon=veracrypt.xpm"
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Free Open-Source filesystem on-the-fly encryption";
     homepage = "https://www.veracrypt.fr/";
-    license = with licenses; [
+    license = with lib.licenses; [
       asl20 # and
       unfree # TrueCrypt License version 3.0
     ];
-    maintainers = with maintainers; [ dsferruzza ];
-    platforms = platforms.linux;
+    maintainers = with lib.maintainers; [
+      dsferruzza
+      ryand56
+    ];
+    platforms = lib.platforms.linux;
   };
 })
