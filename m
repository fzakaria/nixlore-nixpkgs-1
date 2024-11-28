From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grass: use default python version
Date: Thu, 28 Nov 2024 07:52:53 +0000
Message-ID: <359762.patch.5ceee66acce6@nixpkgs.nixlore.dev>
In-Reply-To: <359762@nixpkgs.nixlore.dev>
References: <359762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359762/commits/5ceee66acce696e002cd4e8b23e7b27efc25a19b
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/grass/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/gis/grass/default.nix b/pkgs/applications/gis/grass/default.nix
index 68bbcb46b526..b89e4fd339dc 100644
--- a/pkgs/applications/gis/grass/default.nix
+++ b/pkgs/applications/gis/grass/default.nix
@@ -29,7 +29,7 @@
 , pkg-config
 , postgresql
 , proj
-, python311Packages
+, python3Packages
 , readline
 , sqlite
 , wxGTK32
@@ -37,10 +37,6 @@
 , zstd
 }:
 
-let
-  pyPackages = python311Packages;
-
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "grass";
   version = "8.4.0";
@@ -62,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     geos # for `geos-config`
     netcdf # for `nc-config`
     pkg-config
-  ] ++ (with pyPackages; [ python-dateutil numpy wxpython ]);
+  ] ++ (with python3Packages; [ python-dateutil numpy wxpython ]);
 
   buildInputs = [
     blas
@@ -139,7 +135,7 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     wrapProgram $out/bin/grass \
     --set PYTHONPATH $PYTHONPATH \
-    --set GRASS_PYTHON ${pyPackages.python.interpreter} \
+    --set GRASS_PYTHON ${python3Packages.python.interpreter} \
     --suffix LD_LIBRARY_PATH ':' '${gdal}/lib'
     ln -s $out/grass*/lib $out/lib
     ln -s $out/grass*/include $out/include
