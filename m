From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.locationsharinglib: modernize
Date: Mon, 29 Jul 2024 06:02:51 +0000
Message-ID: <330786.patch.3621f09038c2@nixpkgs.nixlore.dev>
In-Reply-To: <330786@nixpkgs.nixlore.dev>
References: <330786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330786/commits/3621f09038c2eb83760a785211770650d658bbc7
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../locationsharinglib/default.nix            | 30 ++++++++++---------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/locationsharinglib/default.nix b/pkgs/development/python-modules/locationsharinglib/default.nix
index be9adbf710da..6b3791c29ac5 100644
--- a/pkgs/development/python-modules/locationsharinglib/default.nix
+++ b/pkgs/development/python-modules/locationsharinglib/default.nix
@@ -7,45 +7,47 @@
   pythonOlder,
   pytz,
   requests,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "locationsharinglib";
   version = "5.0.3";
-  format = "setuptools";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-ar5/gyDnby0aceqqHe8lTQaHafOub+IPKglmct4xEGM=";
   };
 
-  propagatedBuildInputs = [
+  postPatch = ''
+    # Tests requirements want to pull in multiple modules which we don't need
+    substituteInPlace setup.py \
+      --replace-fail "tests_require=test_requirements" "tests_require=[]"
+    cp .VERSION locationsharinglib/.VERSION
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
     coloredlogs
     requests
     cachetools
     pytz
   ];
-  postPatch = ''
-    # Tests requirements want to pull in multiple modules which we don't need
-    substituteInPlace setup.py \
-      --replace "tests_require=test_requirements" "tests_require=[]"
-    substituteInPlace requirements.txt \
-      --replace "coloredlogs>=15.0.1" "coloredlogs" \
-      --replace "pytz>=2023.3" "pytz"
-  '';
 
   # There are no tests
   doCheck = false;
 
   pythonImportsCheck = [ "locationsharinglib" ];
 
-  meta = with lib; {
+  meta = {
     description = "Python package to retrieve coordinates from a Google account";
     homepage = "https://locationsharinglib.readthedocs.io/";
     changelog = "https://github.com/costastf/locationsharinglib/blob/${version}/HISTORY.rst";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fab ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
   };
 }
