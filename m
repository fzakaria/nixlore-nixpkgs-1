From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.labelbox: 3.72.2 -> 3.77.0
Date: Sat, 24 Aug 2024 02:29:02 +0000
Message-ID: <336918.patch.1597c8f235bc@nixpkgs.nixlore.dev>
In-Reply-To: <336918@nixpkgs.nixlore.dev>
References: <336918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336918/commits/1597c8f235bcaf966409a091520124ecff3ba39e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Labelbox/labelbox-python/compare/refs/tags/v.3.72.2...v.3.77.0

Changelog: https://github.com/Labelbox/labelbox-python/blob/v.3.77.0/CHANGELOG.md
---
 .../python-modules/labelbox/default.nix       | 35 ++++++++++---------
 1 file changed, 19 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/labelbox/default.nix b/pkgs/development/python-modules/labelbox/default.nix
index 04f3b74c95fd..cdd195c7a260 100644
--- a/pkgs/development/python-modules/labelbox/default.nix
+++ b/pkgs/development/python-modules/labelbox/default.nix
@@ -4,20 +4,24 @@
   fetchFromGitHub,
   geojson,
   google-api-core,
+  hatchling,
   imagesize,
+  mypy,
   nbconvert,
   nbformat,
   numpy,
   opencv4,
-  packaging,
   pillow,
   pydantic,
   pyproj,
+  pytest-cov-stub,
+  pytest-order,
+  pytest-rerunfailures,
+  pytest-xdist,
   pytestCheckHook,
   python-dateutil,
   pythonOlder,
   requests,
-  setuptools,
   shapely,
   strenum,
   tqdm,
@@ -27,7 +31,7 @@
 
 buildPythonPackage rec {
   pname = "labelbox";
-  version = "3.72.2";
+  version = "3.77.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -36,22 +40,16 @@ buildPythonPackage rec {
     owner = "Labelbox";
     repo = "labelbox-python";
     rev = "refs/tags/v.${version}";
-    hash = "sha256-gor1LFT/XrWxWPwGn8lOkF46p/yrRILZp6fpeV+xvto=";
+    hash = "sha256-kB+w4UWBlnYSqLnv14iB9+10O9z1mwKGit8XLUUdhnk=";
   };
 
-  postPatch = ''
-    substituteInPlace pytest.ini \
-      --replace-fail "--reruns 2 --reruns-delay 10 --durations=20 -n 10" ""
-
-    # disable pytest_plugins which requires `pygeotile`
-    substituteInPlace tests/conftest.py \
-      --replace-fail "pytest_plugins" "_pytest_plugins"
-  '';
-
+  sourceRoot = "${src.name}/libs/labelbox";
 
   pythonRelaxDeps = [ "python-dateutil" ];
 
-  build-system = [ setuptools ];
+  pythonRemoveDeps = [ "opencv-python-headless" ];
+
+  build-system = [ hatchling ];
 
   dependencies = [
     google-api-core
@@ -60,12 +58,13 @@ buildPythonPackage rec {
     requests
     strenum
     tqdm
+    geojson
+    mypy
   ];
 
   optional-dependencies = {
     data = [
       shapely
-      geojson
       numpy
       pillow
       opencv4
@@ -74,13 +73,16 @@ buildPythonPackage rec {
       pyproj
       # pygeotile
       typing-extensions
-      packaging
     ];
   };
 
   nativeCheckInputs = [
     nbconvert
     nbformat
+    pytest-cov-stub
+    pytest-order
+    pytest-rerunfailures
+    pytest-xdist
     pytestCheckHook
   ] ++ optional-dependencies.data;
 
@@ -89,6 +91,7 @@ buildPythonPackage rec {
     "tests/integration"
     # Missing requirements
     "tests/data"
+    "tests/unit/test_label_data_type.py"
   ];
 
   pythonImportsCheck = [ "labelbox" ];
