From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hedgewars: update meta
Date: Sat, 15 Mar 2025 13:08:11 +0000
Message-ID: <390128.patch.05bec881e8a1@nixpkgs.nixlore.dev>
In-Reply-To: <390128@nixpkgs.nixlore.dev>
References: <390128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390128/commits/05bec881e8a12eb4e9efaaf83c92fc05db36cd7c
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hedgewars/package.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/he/hedgewars/package.nix b/pkgs/by-name/he/hedgewars/package.nix
index 387ba5905b2b..dd8e4de598b8 100644
--- a/pkgs/by-name/he/hedgewars/package.nix
+++ b/pkgs/by-name/he/hedgewars/package.nix
@@ -113,10 +113,19 @@ stdenv.mkDerivation {
     }"
   ];
 
-  meta = with lib; {
-    description = "Turn-based strategy artillery game similar to Worms";
+  meta = {
+    description = "Funny turn-based artillery game, featuring fighting hedgehogs!";
     homepage = "https://hedgewars.org/";
-    license = licenses.gpl2Plus;
+    license = with lib.licenses; [
+      gpl2Only
+
+      # Assets
+      fdl12Only
+
+      # Fonts
+      bitstreamVera
+      asl20
+    ];
     longDescription = ''
       Each player controls a team of several hedgehogs. During the course of
       the game, players take turns with one of their hedgehogs. They then use
@@ -140,11 +149,10 @@ stdenv.mkDerivation {
       contact with explosions, to zero (the damage dealt to the attacked
       hedgehog or hedgehogs after a player's or CPU turn is shown only when
       all movement on the battlefield has ceased).'';
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       kragniz
       fpletz
     ];
-    broken = stdenv.hostPlatform.isDarwin;
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
 }
