From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.gogol-*: mark deprecated packages as broken
Date: Sun, 26 Jan 2025 22:56:03 +0000
Message-ID: <377154.patch.4ded44b38fb4@nixpkgs.nixlore.dev>
In-Reply-To: <377154@nixpkgs.nixlore.dev>
References: <377154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377154/commits/4ded44b38fb40dfc4bc236907538cb7f827f7cbd
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

these packages have been removed from gogol and therefore haven't been updated anymore in a long while
---
 .../configuration-hackage2nix/broken.yaml     | 13 ++++++++++
 .../haskell-modules/hackage-packages.nix      | 26 +++++++++++++++++++
 2 files changed, 39 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index a0b76c871ed5..380c1df60b34 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -6904,3 +6904,16 @@ broken-packages:
   - zxcvbn-dvorak # failure in job https://hydra.nixos.org/build/233194326 at 2023-09-02
   - zydiskell # failure in job https://hydra.nixos.org/build/233259592 at 2023-09-02
   - zyre2 # failure in job https://hydra.nixos.org/build/233215215 at 2023-09-02
+  - gogol-autoscaler # failure in job https://hydra.nixos.org/build/286424983 at 2025-01-25
+  - gogol-cloudmonitoring # failure in job https://hydra.nixos.org/build/286425107 at 2025-01-25
+  - gogol-freebasesearch # failure in job https://hydra.nixos.org/build/286425212 at 2025-01-25
+  - gogol-latencytest # failure in job https://hydra.nixos.org/build/286425310 at 2025-01-25
+  - gogol-maps-coordinate # failure in job https://hydra.nixos.org/build/286425367 at 2025-01-25
+  - gogol-maps-engine # failure in job https://hydra.nixos.org/build/286425135 at 2025-01-25
+  - gogol-photoslibrary # failure in job https://hydra.nixos.org/build/286425346 at 2025-01-25
+  - gogol-prediction # failure in job https://hydra.nixos.org/build/286425008 at 2025-01-25
+  - gogol-resourceviews # failure in job https://hydra.nixos.org/build/286425105 at 2025-01-25
+  - gogol-taskqueue # failure in job https://hydra.nixos.org/build/286425106 at 2025-01-25
+  - gogol-useraccounts # failure in job https://hydra.nixos.org/build/286425223 at 2025-01-25
+  - gogol-admin-emailmigration # failure in job https://hydra.nixos.org/build/286425186 at 2025-01-25
+  - gogol-affiliates # failure in job https://hydra.nixos.org/build/286424930 at 2025-01-25
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index a91bdb3a9c59..245025742f43 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -127453,6 +127453,8 @@ self: {
        libraryHaskellDepends = [ base gogol-core ];
        description = "Google Email Migration API v2 SDK";
        license = "unknown";
+       hydraPlatforms = lib.platforms.none;
+       broken = true;
      }) {};
 
   "gogol-admin-reports" = callPackage
@@ -127497,6 +127499,8 @@ self: {
        libraryHaskellDepends = [ base gogol-core ];
        description = "Google Affiliate Network SDK";
        license = "unknown";
+       hydraPlatforms = lib.platforms.none;
+       broken = true;
      }) {};
 
   "gogol-alertcenter" = callPackage
@@ -127662,6 +127666,8 @@ self: {
        libraryHaskellDepends = [ base gogol-core ];
        description = "Google Compute Engine Autoscaler SDK";
        license = "unknown";
+       hydraPlatforms = lib.platforms.none;
+       broken = true;
      }) {};
 
   "gogol-bigquery" = callPackage
@@ -127849,6 +127855,8 @@ self: {
        libraryHaskellDepends = [ base gogol-core ];
        description = "Google Cloud Monitoring SDK";
        license = "unknown";
+       hydraPlatforms = lib.platforms.none;
+       broken = true;
      }) {};
 
   "gogol-cloudprivatecatalog" = callPackage
@@ -128346,6 +128354,8 @@ self: {
        libraryHaskellDepends = [ base gogol-core ];
        description = "Google Freebase Search SDK";
        license = "unknown";
+       hydraPlatforms = lib.platforms.none;
+       broken = true;
      }) {};
 
   "gogol-fusiontables" = callPackage
@@ -128544,6 +128554,8 @@ self: {
        libraryHaskellDepends = [ base gogol-core ];
        description = "Google Cloud Network Performance Monitoring SDK";
        license = "unknown";
+       hydraPlatforms = lib.platforms.none;
+       broken = true;
      }) {};
 
   "gogol-libraryagent" = callPackage
@@ -128588,6 +128600,8 @@ self: {
        libraryHaskellDepends = [ base gogol-core ];
        description = "Google Maps Coordinate SDK";
        license = "unknown";
+       hydraPlatforms = lib.platforms.none;
+       broken = true;
      }) {};
 
   "gogol-maps-engine" = callPackage
@@ -128599,6 +128613,8 @@ self: {
        libraryHaskellDepends = [ base gogol-core ];
        description = "Google Maps Engine SDK";
        license = "unknown";
+       hydraPlatforms = lib.platforms.none;
+       broken = true;
      }) {};
 
   "gogol-mirror" = callPackage
@@ -128698,6 +128714,8 @@ self: {
        libraryHaskellDepends = [ base gogol-core ];
        description = "Google Photos Library SDK";
        license = "unknown";
+       hydraPlatforms = lib.platforms.none;
+       broken = true;
      }) {};
 
   "gogol-play-moviespartner" = callPackage
@@ -128764,6 +128782,8 @@ self: {
        libraryHaskellDepends = [ base gogol-core ];
        description = "Google Prediction SDK";
        license = "unknown";
+       hydraPlatforms = lib.platforms.none;
+       broken = true;
      }) {};
 
   "gogol-proximitybeacon" = callPackage
@@ -128863,6 +128883,8 @@ self: {
        libraryHaskellDepends = [ base gogol-core ];
        description = "Google Compute Engine Instance Groups SDK";
        license = "unknown";
+       hydraPlatforms = lib.platforms.none;
+       broken = true;
      }) {};
 
   "gogol-run" = callPackage
@@ -129171,6 +129193,8 @@ self: {
        libraryHaskellDepends = [ base gogol-core ];
        description = "Google TaskQueue SDK";
        license = "unknown";
+       hydraPlatforms = lib.platforms.none;
+       broken = true;
      }) {};
 
   "gogol-testing" = callPackage
@@ -129259,6 +129283,8 @@ self: {
        libraryHaskellDepends = [ base gogol-core ];
        description = "Google Cloud User Accounts SDK";
        license = "unknown";
+       hydraPlatforms = lib.platforms.none;
+       broken = true;
      }) {};
 
   "gogol-vault" = callPackage
