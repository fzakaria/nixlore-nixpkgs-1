From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.webtest: 3.0.0 -> 3.0.1
Date: Sun, 08 Sep 2024 08:35:29 +0000
Message-ID: <340467.patch.7e3434b6d32f@nixpkgs.nixlore.dev>
In-Reply-To: <340467@nixpkgs.nixlore.dev>
References: <340467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340467/commits/7e3434b6d32f77e548d0952260dd3271be661a8c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Pylons/webtest/blob/3.0.1/CHANGELOG.rst
---
 .../python-modules/webtest/default.nix        | 27 +++++++------------
 1 file changed, 9 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/webtest/default.nix b/pkgs/development/python-modules/webtest/default.nix
index 15a36b3dc8f1..fc99b2a23c98 100644
--- a/pkgs/development/python-modules/webtest/default.nix
+++ b/pkgs/development/python-modules/webtest/default.nix
@@ -3,12 +3,11 @@
   beautifulsoup4,
   buildPythonPackage,
   fetchPypi,
-  fetchpatch,
   pastedeploy,
   pyquery,
   pytestCheckHook,
   pythonOlder,
-  six,
+  setuptools,
   waitress,
   webob,
   wsgiproxy2,
@@ -16,29 +15,20 @@
 
 buildPythonPackage rec {
   pname = "webtest";
-  version = "3.0.0";
-  format = "setuptools";
+  version = "3.0.1";
+  pyproject = true;
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
-    pname = "WebTest";
-    inherit version;
-    hash = "sha256-VL2WlyWDjZhhqfon+Nlx950nXZSuJV9cUB9Tu22ZKes=";
+    inherit pname version;
+    hash = "sha256-STtcgC+JSKZbXjoa1bJSTuXhq2DNcT2aPaO42ggsBv4=";
   };
 
-  patches = [
-    (fetchpatch {
-      # Replace deprecated unittest aliases for Python 3.12
-      name = "webtest-python312-compat.patch";
-      url = "https://github.com/Pylons/webtest/commit/d82ec5bd2cf3c7109a1d49ad9fa802ae1eae1763.patch";
-      hash = "sha256-hSwxAxAI3Eo28I8S+r2k/hFG8TlzrVYup3MuTsE+xXk=";
-    })
-  ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     beautifulsoup4
-    six
     waitress
     webob
   ];
@@ -57,6 +47,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Helper to test WSGI applications";
     homepage = "https://webtest.readthedocs.org/";
+    changelog = "https://github.com/Pylons/webtest/blob/${version}/CHANGELOG.rst";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
