From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.rasterio: drop dependency on oldest-supported-numpy
Date: Mon, 15 Apr 2024 20:26:24 +0000
Message-ID: <304358.patch.60f02a9c3580@nixpkgs.nixlore.dev>
In-Reply-To: <304358@nixpkgs.nixlore.dev>
References: <304358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304358/commits/60f02a9c35801066e49720ae61287de304744c22
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According
https://github.com/scipy/oldest-supported-numpy/blob/main/README.rst ,
oldest-supported-numpy should not be needed since numpy 1.25.0.
---
 pkgs/development/python-modules/rasterio/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/rasterio/default.nix b/pkgs/development/python-modules/rasterio/default.nix
index a0c36e648c6d..20eb3df934d4 100644
--- a/pkgs/development/python-modules/rasterio/default.nix
+++ b/pkgs/development/python-modules/rasterio/default.nix
@@ -19,7 +19,6 @@
 , ipython
 , matplotlib
 , numpy
-, oldest-supported-numpy
 , packaging
 , pytest-randomly
 , setuptools
@@ -58,7 +57,6 @@ buildPythonPackage rec {
     cython_3
     gdal
     numpy
-    oldest-supported-numpy
     setuptools
     wheel
   ];
