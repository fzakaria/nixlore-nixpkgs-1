From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] python312Packages.rioxarray: skip tests that fail with GDAL 3.11
Date: Fri, 09 May 2025 16:41:01 +0000
Message-ID: <405646.patch.cd4ae0136590@nixpkgs.nixlore.dev>
In-Reply-To: <405646@nixpkgs.nixlore.dev>
References: <405646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405646/commits/cd4ae0136590e9a811012dbd9b88b53bce14fcd6
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rioxarray/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/rioxarray/default.nix b/pkgs/development/python-modules/rioxarray/default.nix
index 908a2b7b372f..e7e761cd78eb 100644
--- a/pkgs/development/python-modules/rioxarray/default.nix
+++ b/pkgs/development/python-modules/rioxarray/default.nix
@@ -52,6 +52,11 @@ buildPythonPackage rec {
     [
       # AssertionError: assert 535727386 == 535691205
       "test_clip_geojson__no_drop"
+      # Fails with GDAL 3.11 warning
+      "test_rasterio_vrt"
+      # Fails with small numerical errors on GDAL 3.11
+      "test_rasterio_vrt_gcps"
+      "test_reproject__gcps"
     ]
     ++ lib.optionals stdenv.hostPlatform.isAarch64 [
       # numerical errors
