From: "sodiboo" <git@sodi.boo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/20] simutrans: rename "binaries" -> simutrans-bin
Date: Wed, 01 May 2024 23:52:13 +0000
Message-ID: <308395.patch.46e31765d3ae@nixpkgs.nixlore.dev>
In-Reply-To: <308395@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395/commits/46e31765d3ae66722c54954cdaea148c0942acb8
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simutrans/package.nix | 14 ++++++++------
 pkgs/top-level/all-packages.nix       |  2 +-
 2 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/si/simutrans/package.nix b/pkgs/by-name/si/simutrans/package.nix
index 9f829fc55d8b..085b88800a96 100644
--- a/pkgs/by-name/si/simutrans/package.nix
+++ b/pkgs/by-name/si/simutrans/package.nix
@@ -271,8 +271,10 @@ let
   withPaks =
     paks:
     symlinkJoin {
-      inherit (binaries) name;
-      paths = [ binaries ] ++ paks;
+      pname = "simutrans";
+      inherit version;
+
+      paths = [ simutrans-bin ] ++ paks;
       nativeBuildInputs = [ makeWrapper ];
       # The game has three directories it reads data from:
       #
@@ -342,15 +344,15 @@ let
         '';
 
       strip = false;
-      passthru.meta = binaries.meta // {
+      passthru.meta = simutrans-bin.meta // {
         hydraPlatforms = [ ];
       };
-      passthru.binaries = binaries;
+      passthru.bin = simutrans-bin;
       passthru.pakSpec = pakSpec;
     };
 
-  binaries = stdenv.mkDerivation {
-    pname = "simutrans";
+  simutrans-bin = stdenv.mkDerivation {
+    pname = "simutrans-bin";
     inherit version src;
 
     sourceRoot = "simutrans-r${src.rev}/trunk";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 91e9769d22e0..e67bbbd3b702 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15245,7 +15245,7 @@ with pkgs;
   tower-pixel-dungeon = callPackage ../games/shattered-pixel-dungeon/tower-pixel-dungeon { };
 
   # get binaries without data built by Hydra
-  simutrans_binaries = lowPrio simutrans.binaries;
+  simutrans-bin = lowPrio simutrans.bin;
 
   soi = callPackage ../games/soi {
     lua = lua5_1;
