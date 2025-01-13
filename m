From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pytest-doctestplus: 1.2.1 -> 1.3.0
Date: Mon, 13 Jan 2025 10:08:26 +0000
Message-ID: <373406.patch.e4457c03f441@nixpkgs.nixlore.dev>
In-Reply-To: <373406@nixpkgs.nixlore.dev>
References: <373406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373406/commits/e4457c03f441182caca0c34a73054ef9cd635593
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/scientific-python/pytest-doctestplus/releases/tag/v1.3.0
---
 .../pytest-doctestplus/default.nix            | 27 +++++++------------
 1 file changed, 10 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-doctestplus/default.nix b/pkgs/development/python-modules/pytest-doctestplus/default.nix
index 911d834c26bb..78f2ce8d5b92 100644
--- a/pkgs/development/python-modules/pytest-doctestplus/default.nix
+++ b/pkgs/development/python-modules/pytest-doctestplus/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  fetchpatch2,
   gitMinimal,
   numpy,
   packaging,
@@ -15,34 +14,27 @@
 
 buildPythonPackage rec {
   pname = "pytest-doctestplus";
-  version = "1.2.1";
-  format = "pyproject";
+  version = "1.3.0";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.9";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-JHKoosjOo00vZfZJlUP663SO7LWcWXhS/ZiDm0cwdnk=";
+    pname = "pytest_doctestplus";
+    inherit version;
+    hash = "sha256-cJrSPqmNqag1rOCkNlyFNxw3bgAPKGDzDebfOm8Acoo=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      name = "python313-compat.patch";
-      url = "https://github.com/scientific-python/pytest-doctestplus/commit/aee0be27a8e8753ac68adc035f098ccc7a9e3678.patch";
-      hash = "sha256-UOG664zm7rJIjm/OXNu6N6jlINNB6UDZOCSUZxy3HrQ=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace pytest_doctestplus/plugin.py \
       --replace-fail '"git"' '"${lib.getExe gitMinimal}"'
   '';
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [ setuptools-scm ];
 
   buildInputs = [ pytest ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     packaging
     setuptools
   ];
@@ -65,7 +57,8 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Pytest plugin with advanced doctest features";
-    homepage = "https://astropy.org";
+    homepage = "https://github.com/scientific-python/pytest-doctestplus";
+    changelog = "https://github.com/scientific-python/pytest-doctestplus/releases/tag/v${version}";
     license = licenses.bsd3;
     maintainers = [ ];
   };
