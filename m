From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] devilutionx: explicitly use SDL2_classic
Date: Wed, 26 Mar 2025 12:43:58 +0000
Message-ID: <393386.patch.fdd32b746bc2@nixpkgs.nixlore.dev>
In-Reply-To: <393386@nixpkgs.nixlore.dev>
References: <393386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393386/commits/fdd32b746bc20981557e95d3faad83baf10dd81b
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/devilutionx/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix    | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/devilutionx/default.nix b/pkgs/games/devilutionx/default.nix
index 87c6accaaad5..c53047136b49 100644
--- a/pkgs/games/devilutionx/default.nix
+++ b/pkgs/games/devilutionx/default.nix
@@ -8,7 +8,7 @@
   pkg-config,
   gettext,
   libsodium,
-  SDL2,
+  SDL2_classic,
   SDL2_image,
   SDL_audiolib,
   flac,
@@ -99,7 +99,7 @@ stdenv.mkDerivation rec {
     fmt
     libpng
     libsodium
-    SDL2
+    SDL2_classic
     SDL2_image
     SDL_audiolib'
   ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 12cd1cdf919c..29ff8d694b1f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15774,7 +15774,7 @@ with pkgs;
 
   devilutionx = callPackage ../games/devilutionx {
     fmt = fmt_9;
-    SDL2 = SDL2.override {
+    SDL2_classic = SDL2_classic.override {
       withStatic = true;
     };
   };
