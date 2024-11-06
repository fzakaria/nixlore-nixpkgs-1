From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/66] python312Packages.pyvicare: 2.32.0 -> 2.35.0
Date: Wed, 06 Nov 2024 22:19:54 +0000
Message-ID: <354094.patch.38cc849365c3@nixpkgs.nixlore.dev>
In-Reply-To: <354094@nixpkgs.nixlore.dev>
References: <354094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354094/commits/38cc849365c328f6fd998e7712102f59d6bd428c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openviess/PyViCare/releases/tag/2.33.0
https://github.com/openviess/PyViCare/releases/tag/2.33.1
https://github.com/openviess/PyViCare/releases/tag/2.34.0
https://github.com/openviess/PyViCare/releases/tag/2.34.1
https://github.com/openviess/PyViCare/releases/tag/2.35.0
---
 .../python-modules/pyvicare/default.nix       | 29 ++++++++++---------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/pyvicare/default.nix b/pkgs/development/python-modules/pyvicare/default.nix
index 69edcefbb4a0..2d60fc3af1f2 100644
--- a/pkgs/development/python-modules/pyvicare/default.nix
+++ b/pkgs/development/python-modules/pyvicare/default.nix
@@ -3,45 +3,46 @@
   authlib,
   buildPythonPackage,
   fetchFromGitHub,
-  pkce,
+  poetry-core,
+  requests,
+  pytest-cov-stub,
   pytestCheckHook,
-  pythonOlder,
   simplejson,
 }:
 
 buildPythonPackage rec {
   pname = "pyvicare";
-  version = "2.32.0";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  version = "2.35.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "somm15";
+    owner = "openviess";
     repo = "PyViCare";
     rev = "refs/tags/${version}";
-    hash = "sha256-qK5JCaCL+gbgNcBo5IjhlRrXD1IhA1B56hmcjvPie6Y=";
+    hash = "sha256-5VvbbCQTc2EG7YsQlPd3BRwDtJzIuEX2yLs2RWFeFDM=";
   };
 
   postPatch = ''
-    substituteInPlace setup.py \
-      --replace "version_config=True," 'version="${version}",' \
-      --replace "'setuptools-git-versioning<1.8.0'" ""
+    substituteInPlace pyproject.toml \
+      --replace-fail 'version = "0.1.0"' 'version = "${version}"'
   '';
 
-  propagatedBuildInputs = [
+  build-system = [ poetry-core ];
+
+  dependencies = [
     authlib
-    pkce
+    requests
   ];
 
   nativeCheckInputs = [
+    pytest-cov-stub
     pytestCheckHook
-    simplejson
   ];
 
   pythonImportsCheck = [ "PyViCare" ];
 
   meta = with lib; {
+    changelog = "https://github.com/openviess/PyViCare/releases/tag/${version}";
     description = "Python Library to access Viessmann ViCare API";
     homepage = "https://github.com/somm15/PyViCare";
     license = with licenses; [ asl20 ];
