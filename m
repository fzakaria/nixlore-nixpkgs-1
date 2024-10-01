From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] gnubg: fix `desktopItems`
Date: Tue, 01 Oct 2024 21:18:02 +0000
Message-ID: <345778.patch.5a8577b47a46@nixpkgs.nixlore.dev>
In-Reply-To: <345778@nixpkgs.nixlore.dev>
References: <345778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345778/commits/5a8577b47a46792a517f6708b6f6c8f1174105e5
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gnubg/default.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/games/gnubg/default.nix b/pkgs/games/gnubg/default.nix
index 84bc7f5df8af..18d5698fd23e 100644
--- a/pkgs/games/gnubg/default.nix
+++ b/pkgs/games/gnubg/default.nix
@@ -18,15 +18,17 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--with-gtk" "--with--board3d" ];
 
-  desktopItems = makeDesktopItem {
-    desktopName = "GNU Backgammon";
-    name = pname;
-    genericName = "Backgammon";
-    comment = meta.description;
-    exec = pname;
-    icon = pname;
-    categories = [ "Game" "GTK" "StrategyGame" ];
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      desktopName = "GNU Backgammon";
+      name = pname;
+      genericName = "Backgammon";
+      comment = meta.description;
+      exec = pname;
+      icon = pname;
+      categories = [ "Game" "GTK" "StrategyGame" ];
+    })
+  ];
 
   meta = with lib;
     { description = "World class backgammon application";
