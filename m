From: "Hugo Lageneste" <hugo.lageneste@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdal: fix build
Date: Thu, 01 May 2025 19:21:58 +0000
Message-ID: <403400.patch.556f921837d6@nixpkgs.nixlore.dev>
In-Reply-To: <403400@nixpkgs.nixlore.dev>
References: <403400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403400/commits/556f921837d67ea37b04a7f93ab3940c84ca61c6
X-GitHub-Login: hugolgst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

failing hydra build https://hydra.nixos.org/build/296001154
---
 pkgs/by-name/gd/gdal/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gd/gdal/package.nix b/pkgs/by-name/gd/gdal/package.nix
index c507512dd9f5..05690ae7be12 100644
--- a/pkgs/by-name/gd/gdal/package.nix
+++ b/pkgs/by-name/gd/gdal/package.nix
@@ -292,6 +292,8 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # flaky on macos
       "test_rda_download_queue"
+      # https://github.com/OSGeo/gdal/commit/fa0ac7544af837613e9831d4d2841dd6bf735e1f
+      "test_ogr_gpkg_arrow_stream_huge_array"
     ]
     ++ lib.optionals (lib.versionOlder proj.version "8") [
       "test_ogr_parquet_write_crs_without_id_in_datum_ensemble_members"
