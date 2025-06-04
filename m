From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flare: refactor meta and pname
Date: Wed, 04 Jun 2025 19:24:08 +0000
Message-ID: <414025.patch.8f856e670c97@nixpkgs.nixlore.dev>
In-Reply-To: <414025@nixpkgs.nixlore.dev>
References: <414025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414025/commits/8f856e670c97f6f2d130d00f9aaf04c31092bb6c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flare/engine.nix | 12 ++++++------
 pkgs/by-name/fl/flare/game.nix   | 12 ++++++------
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/fl/flare/engine.nix b/pkgs/by-name/fl/flare/engine.nix
index 41feaac20101..d466f032dd8c 100644
--- a/pkgs/by-name/fl/flare/engine.nix
+++ b/pkgs/by-name/fl/flare/engine.nix
@@ -15,8 +15,8 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "flareteam";
-    repo = pname;
-    rev = "v${version}";
+    repo = "flare-engine";
+    tag = "v${version}";
     hash = "sha256-DIzfTqwZJ8NAPB/TWzvPjepHb7hIbIr+Kk+doXJmpLc=";
   };
 
@@ -30,14 +30,14 @@ stdenv.mkDerivation rec {
     SDL2_ttf
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Free/Libre Action Roleplaying Engine";
     homepage = "https://github.com/flareteam/flare-engine";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       aanderse
       McSinyx
     ];
-    license = [ licenses.gpl3 ];
-    platforms = platforms.unix;
+    license = [ lib.licenses.gpl3Plus ];
+    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/fl/flare/game.nix b/pkgs/by-name/fl/flare/game.nix
index 74dbcaaaae31..e726d3a290e0 100644
--- a/pkgs/by-name/fl/flare/game.nix
+++ b/pkgs/by-name/fl/flare/game.nix
@@ -11,21 +11,21 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "flareteam";
-    repo = pname;
-    rev = "v${version}";
+    repo = "flare-game";
+    tag = "v${version}";
     hash = "sha256-tINIwxyQn8eeJCHwRmAMo2TYRgrgJlGaUrnrgbmM3Jo=";
   };
 
   nativeBuildInputs = [ cmake ];
 
-  meta = with lib; {
+  meta = {
     description = "Fantasy action RPG using the FLARE engine";
     homepage = "https://github.com/flareteam/flare-game";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       aanderse
       McSinyx
     ];
-    license = [ licenses.cc-by-sa-30 ];
-    platforms = platforms.unix;
+    license = [ lib.licenses.cc-by-sa-30 ];
+    platforms = lib.platforms.unix;
   };
 }
