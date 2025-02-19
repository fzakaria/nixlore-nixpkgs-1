From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.h5py: 3.12.1 -> 3.13.0
Date: Wed, 19 Feb 2025 09:25:12 +0000
Message-ID: <383285.patch.a560b646c1d6@nixpkgs.nixlore.dev>
In-Reply-To: <383285@nixpkgs.nixlore.dev>
References: <383285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383285/commits/a560b646c1d6fb0555af1bcca9a49aed4de35bb1
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/h5py/h5py/blob/3.13.0/docs/whatsnew/3.13.rst
---
 pkgs/development/python-modules/h5py/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/h5py/default.nix b/pkgs/development/python-modules/h5py/default.nix
index cd60ecd9100a..a7965b4acc35 100644
--- a/pkgs/development/python-modules/h5py/default.nix
+++ b/pkgs/development/python-modules/h5py/default.nix
@@ -22,7 +22,7 @@ let
   mpiSupport = hdf5.mpiSupport;
 in
 buildPythonPackage rec {
-  version = "3.12.1";
+  version = "3.13.0";
   pname = "h5py";
   pyproject = true;
 
@@ -30,7 +30,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Mm1wtT0xuqYfALiqX5XC/LliGj7oNl13DFUaE9u8v98=";
+    hash = "sha256-GHDkZRhyACPahdCJWhlg/yzjmMVnHqw7GkHsaWtxBcM=";
   };
 
   pythonRelaxDeps = [ "mpi4py" ];
@@ -41,6 +41,7 @@ buildPythonPackage rec {
     substituteInPlace pyproject.toml \
       --replace-fail "numpy >=2.0.0, <3" "numpy"
     substituteInPlace setup.py \
+      --replace-fail "mpi4py ==4.0.1" "mpi4py" \
       --replace-fail "mpi4py ==3.1.6" "mpi4py"
   '';
 
