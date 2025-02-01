From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.javaproperties: fix build, misc. cleanup
Date: Sat, 01 Feb 2025 21:30:54 +0000
Message-ID: <378655.patch.f3596f25368d@nixpkgs.nixlore.dev>
In-Reply-To: <378655@nixpkgs.nixlore.dev>
References: <378655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378655/commits/f3596f25368d15c99bdae25fba422c577f86e0ea
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/javaproperties/default.nix | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/javaproperties/default.nix b/pkgs/development/python-modules/javaproperties/default.nix
index 1c123bec7ae1..6c7aba178be6 100644
--- a/pkgs/development/python-modules/javaproperties/default.nix
+++ b/pkgs/development/python-modules/javaproperties/default.nix
@@ -2,27 +2,27 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
-  six,
+  hatchling,
   pytestCheckHook,
   python-dateutil,
+  pythonOlder,
 }:
 
 buildPythonPackage rec {
   version = "0.8.2";
   pname = "javaproperties";
-  format = "pyproject";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "jwodder";
-    repo = pname;
+    repo = "javaproperties";
     tag = "v${version}";
     sha256 = "sha256-8Deo6icInp7QpTqa+Ou6l36/23skxKOYRef2GbumDqo=";
   };
 
-  nativeBuildInputs = [ setuptools ];
-
-  propagatedBuildInputs = [ six ];
+  build-system = [ hatchling ];
 
   nativeCheckInputs = [
     python-dateutil
@@ -33,10 +33,10 @@ buildPythonPackage rec {
 
   disabledTestPaths = [ "test/test_propclass.py" ];
 
-  meta = with lib; {
-    description = "Microsoft Azure API Management Client Library for Python";
-    homepage = "https://github.com/Azure/azure-sdk-for-python";
-    license = licenses.mit;
+  meta = {
+    description = "Python library for reading and writing Java .properties files";
+    homepage = "https://github.com/jwodder/javaproperties";
+    license = lib.licenses.mit;
     maintainers = [ ];
   };
 }
