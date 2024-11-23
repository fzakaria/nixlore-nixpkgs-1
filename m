From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gdal: disable flaky tests
Date: Sat, 23 Nov 2024 10:46:13 +0000
Message-ID: <358389.patch.50f4cea4603e@nixpkgs.nixlore.dev>
In-Reply-To: <358389@nixpkgs.nixlore.dev>
References: <358389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358389/commits/50f4cea4603e2752bb0ecadf9e8b3c75e40d774b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling a few tests that have been reported by various users and
upstream to be inconsistent to avoid transient failures and triggering
rebuilds.

(cherry picked from commit a413763d8856a7a49ee777ac076b28c8502fba69)
---
 pkgs/development/libraries/gdal/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
index a339951b7294..b33641a3442a 100644
--- a/pkgs/development/libraries/gdal/default.nix
+++ b/pkgs/development/libraries/gdal/default.nix
@@ -288,6 +288,11 @@ stdenv.mkDerivation (finalAttrs: {
       # failing for unknown reason
       # https://github.com/OSGeo/gdal/pull/10806#issuecomment-2362054085
       "test_ogr_gmlas_billion_laugh"
+      # Flaky on hydra, collected in https://github.com/NixOS/nixpkgs/pull/327323.
+      "test_ogr_gmlas_huge_processing_time"
+      "test_ogr_gpkg_background_rtree_build"
+      "test_vsiaz_fake_write"
+      "test_vsioss_6"
     ]
     ++ lib.optionals (!stdenv.hostPlatform.isx86_64) [
       # likely precision-related expecting x87 behaviour
