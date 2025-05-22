From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] meilisearch_1_11: init at 1.11.3
Date: Thu, 22 May 2025 13:54:57 +0000
Message-ID: <409773.patch.83a5adfbd0d7@nixpkgs.nixlore.dev>
In-Reply-To: <409773@nixpkgs.nixlore.dev>
References: <409773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409773/commits/83a5adfbd0d74ec93580bb43a861a9166094e3d8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9b8ced6e698f3cd5d92882bd7e10e7ddbbe7d19e)
---
 pkgs/by-name/me/meilisearch/package.nix | 20 +++++++++++++++++---
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/meilisearch/package.nix b/pkgs/by-name/me/meilisearch/package.nix
index 7336f922581b..20849417bd41 100644
--- a/pkgs/by-name/me/meilisearch/package.nix
+++ b/pkgs/by-name/me/meilisearch/package.nix
@@ -4,10 +4,24 @@
   fetchFromGitHub,
   nixosTests,
   nix-update-script,
+  version ? "1.14.0",
 }:
 
 let
-  version = "1.14.0";
+  # Version 1.11 is kept here as it was the last version not to support dumpless
+  # upgrades, meaning NixOS systems that have set up their data before 25.05
+  # would not be able to update to 1.12+ without manual data migration.
+  # We're planning to remove it towards NixOS 25.11. Make sure to update
+  # the meilisearch module accordingly and to remove the meilisearch_1_11
+  # attribute from all-packages.nix at that point too.
+  hashes = {
+    "1.14.0" = "sha256-nPOhiJJbZCr9PBlR6bsZ9trSn/2XCI2O+nXeYbZEQpU=";
+    "1.11.3" = "sha256-CVofke9tOGeDEhRHEt6EYwT52eeAYNqlEd9zPpmXQ2U=";
+  };
+  cargoHashes = {
+    "1.14.0" = "sha256-8fcOXAzheG9xm1v7uD3T+6oc/dD4cjtu3zzBBh2EkcE=";
+    "1.11.3" = "sha256-cEJTokDJQuc9Le5+3ObMDNJmEhWEb+Qh0TV9xZkD9D8=";
+  };
 in
 rustPlatform.buildRustPackage {
   pname = "meilisearch";
@@ -17,13 +31,13 @@ rustPlatform.buildRustPackage {
     owner = "meilisearch";
     repo = "meiliSearch";
     tag = "v${version}";
-    hash = "sha256-nPOhiJJbZCr9PBlR6bsZ9trSn/2XCI2O+nXeYbZEQpU=";
+    hash = hashes.${version};
   };
 
   cargoBuildFlags = [ "--package=meilisearch" ];
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-8fcOXAzheG9xm1v7uD3T+6oc/dD4cjtu3zzBBh2EkcE=";
+  cargoHash = cargoHashes.${version};
 
   # Default features include mini dashboard which downloads something from the internet.
   buildNoDefaultFeatures = true;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5c2bd51149a4..b135e232929c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16297,6 +16297,8 @@ with pkgs;
     icu = icu71;
   };
 
+  meilisearch_1_11 = callPackage ../by-name/me/meilisearch/package.nix { version = "1.11.3"; };
+
   mongocxx = callPackage ../development/libraries/mongocxx/default.nix { };
 
   muse = libsForQt5.callPackage ../applications/audio/muse { };
