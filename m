From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rasterio: 1.3.11 -> 1.4.0
Date: Thu, 26 Sep 2024 14:05:02 +0000
Message-ID: <344664.patch.2952c37b3eae@nixpkgs.nixlore.dev>
In-Reply-To: <344664@nixpkgs.nixlore.dev>
References: <344664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344664/commits/2952c37b3eaede758f16590eb9710e558a16a795
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rasterio/default.nix         | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/rasterio/default.nix b/pkgs/development/python-modules/rasterio/default.nix
index 3365f12c1bc3..35d298665ce3 100644
--- a/pkgs/development/python-modules/rasterio/default.nix
+++ b/pkgs/development/python-modules/rasterio/default.nix
@@ -15,6 +15,7 @@
   click-plugins,
   cligj,
   cython,
+  fsspec,
   gdal,
   hypothesis,
   ipython,
@@ -32,7 +33,7 @@
 
 buildPythonPackage rec {
   pname = "rasterio";
-  version = "1.3.11";
+  version = "1.4.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -41,17 +42,13 @@ buildPythonPackage rec {
     owner = "rasterio";
     repo = "rasterio";
     rev = "refs/tags/${version}";
-    hash = "sha256-Yh3n2oyARf7LAtJU8Oa3WWc+oscl7e2N7jpW0v1uTVk=";
+    hash = "sha256-A8o8FYuhlzL6Wl6sfB7D2KRAKZl28E6K2AdUik9zmgs=";
   };
 
   postPatch = ''
-    # remove useless import statement requiring distutils to be present at the runtime
-    substituteInPlace rasterio/rio/calc.py \
-      --replace-fail "from distutils.version import LooseVersion" ""
-
     # relax numpy dependency
     substituteInPlace pyproject.toml \
-      --replace-fail "numpy>=2.0.0,<3.0" "numpy"
+      --replace-fail "numpy>=2" "numpy"
   '';
 
   nativeBuildInputs = [
@@ -81,6 +78,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     boto3
+    fsspec
     hypothesis
     packaging
     pytestCheckHook
@@ -99,6 +97,11 @@ buildPythonPackage rec {
   disabledTests = [
     # flaky
     "test_outer_boundless_pixel_fidelity"
+
+    # require internet connection
+    "test_issue1982"
+    "test_opener_fsspec_http_fs"
+    "test_fsspec_http_msk_sidecar"
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ "test_reproject_error_propagation" ];
 
   pythonImportsCheck = [ "rasterio" ];
