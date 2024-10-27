From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.nexusformat: refactor
Date: Sun, 27 Oct 2024 03:44:55 +0000
Message-ID: <351557.patch.5780b4f95797@nixpkgs.nixlore.dev>
In-Reply-To: <351557@nixpkgs.nixlore.dev>
References: <351557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351557/commits/5780b4f957971c29958f69c38b055845c695b54c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update ordering
- fix changelog URL
- remove superfluous comments
---
 .../python-modules/nexusformat/default.nix    | 25 ++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/nexusformat/default.nix b/pkgs/development/python-modules/nexusformat/default.nix
index 0c92f822f761..ae685948c3a0 100644
--- a/pkgs/development/python-modules/nexusformat/default.nix
+++ b/pkgs/development/python-modules/nexusformat/default.nix
@@ -2,31 +2,28 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-
-  # build-system
-  setuptools,
-  setuptools-scm,
-
-  # tests
-  pytestCheckHook,
-
-  # dependencies
   h5py,
   hdf5plugin,
   numpy,
+  pytestCheckHook,
+  pythonOlder,
   scipy,
+  setuptools-scm,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "nexusformat";
   version = "1.0.7";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-SSS6LTOdqLTHNGpBRO7UELF9qJb/sG8EwrE/azxk7wM=";
   };
 
-  pyproject = true;
-
   build-system = [
     setuptools
     setuptools-scm
@@ -39,14 +36,14 @@ buildPythonPackage rec {
     scipy
   ];
 
-  pythonImportsCheck = [ "nexusformat.nexus" ];
-
   nativeCheckInputs = [ pytestCheckHook ];
 
+  pythonImportsCheck = [ "nexusformat.nexus" ];
+
   meta = with lib; {
     description = "Python API to open, create, and manipulate NeXus data written in the HDF5 format";
     homepage = "https://github.com/nexpy/nexusformat";
-    changelog = "https://github.com/nexpy/nexusformat/releases/tag/${version}";
+    changelog = "https://github.com/nexpy/nexusformat/releases/tag/v${version}";
     license = licenses.bsd3;
     maintainers = with maintainers; [ oberth-effect ];
   };
