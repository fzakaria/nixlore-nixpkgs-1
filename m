From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] barrage: migrate to by-name
Date: Sun, 25 Feb 2024 03:33:12 +0000
Message-ID: <291286.patch.674fc88fdaaa@nixpkgs.nixlore.dev>
In-Reply-To: <291286@nixpkgs.nixlore.dev>
References: <291286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291286/commits/674fc88fdaaacd07dec21fb1969d301abc159866
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/barrage/package.nix   | 33 +++++++++++++++++++++++++++
 pkgs/games/lgames/barrage/default.nix | 33 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 --
 3 files changed, 33 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/by-name/ba/barrage/package.nix
 delete mode 100644 pkgs/games/lgames/barrage/default.nix

diff --git a/pkgs/by-name/ba/barrage/package.nix b/pkgs/by-name/ba/barrage/package.nix
new file mode 100644
index 000000000000..a606d4f3dfdf
--- /dev/null
+++ b/pkgs/by-name/ba/barrage/package.nix
@@ -0,0 +1,33 @@
+{ lib
+, SDL
+, SDL_mixer
+, fetchurl
+, stdenv
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "barrage";
+  version = "1.0.7";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/lgames/barrage-${finalAttrs.version}.tar.gz";
+    hash = "sha256-cGYrG7A4Ffh51KyR+UpeWu7A40eqxI8g4LefBIs18kg=";
+  };
+
+  buildInputs = [
+    SDL
+    SDL_mixer
+  ];
+
+  hardeningDisable = [ "format" ];
+
+  meta = {
+    homepage = "https://lgames.sourceforge.io/Barrage/";
+    description = "A destructive action game";
+    license = with lib.licenses; [ gpl2Plus ];
+    mainProgram = "barrage";
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    inherit (SDL.meta) platforms;
+    broken = stdenv.isDarwin;
+  };
+})
diff --git a/pkgs/games/lgames/barrage/default.nix b/pkgs/games/lgames/barrage/default.nix
deleted file mode 100644
index a606d4f3dfdf..000000000000
--- a/pkgs/games/lgames/barrage/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib
-, SDL
-, SDL_mixer
-, fetchurl
-, stdenv
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "barrage";
-  version = "1.0.7";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/lgames/barrage-${finalAttrs.version}.tar.gz";
-    hash = "sha256-cGYrG7A4Ffh51KyR+UpeWu7A40eqxI8g4LefBIs18kg=";
-  };
-
-  buildInputs = [
-    SDL
-    SDL_mixer
-  ];
-
-  hardeningDisable = [ "format" ];
-
-  meta = {
-    homepage = "https://lgames.sourceforge.io/Barrage/";
-    description = "A destructive action game";
-    license = with lib.licenses; [ gpl2Plus ];
-    mainProgram = "barrage";
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    inherit (SDL.meta) platforms;
-    broken = stdenv.isDarwin;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 68530b1cdef9..f8424110a671 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37067,8 +37067,6 @@ with pkgs;
 
   ### GAMES/LGAMES
 
-  barrage = callPackage ../games/lgames/barrage { };
-
   lbreakout2 = callPackage ../games/lgames/lbreakout2 { };
 
   maelstrom = callPackage ../games/maelstrom { };
