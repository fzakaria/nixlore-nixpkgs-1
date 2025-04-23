From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.dask-image: fix failing test
Date: Wed, 23 Apr 2025 08:58:53 +0000
Message-ID: <401072.patch.dc6728cde498@nixpkgs.nixlore.dev>
In-Reply-To: <401072@nixpkgs.nixlore.dev>
References: <401072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401072/commits/dc6728cde4986eedc4deab18b28ebf9313901151
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dask-image/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/dask-image/default.nix b/pkgs/development/python-modules/dask-image/default.nix
index 1c9e706633b7..f22fb5bda5e9 100644
--- a/pkgs/development/python-modules/dask-image/default.nix
+++ b/pkgs/development/python-modules/dask-image/default.nix
@@ -35,6 +35,9 @@ buildPythonPackage rec {
   postPatch = ''
     substituteInPlace dask_image/ndinterp/__init__.py \
       --replace-fail "out_bounds.ptp(axis=1)" "np.ptp(out_bounds, axis=1)"
+
+    substituteInPlace tests/test_dask_image/test_imread/test_core.py \
+      --replace-fail "fh.save(" "fh.write("
   '';
 
   build-system = [
@@ -64,6 +67,7 @@ buildPythonPackage rec {
     # AttributeError: 'str' object has no attribute 'start'
     "test_find_objects"
     "test_3d_find_objects"
+
     # AssertionError (comparing slices)
     "test_find_objects_with_empty_chunks"
   ];
