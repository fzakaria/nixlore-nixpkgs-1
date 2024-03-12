From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cffconvert: init at 2.0.0-unstable-2024-02-12
Date: Tue, 12 Mar 2024 09:55:26 +0000
Message-ID: <295255.r1930591942@nixpkgs.nixlore.dev>
In-Reply-To: <295255@nixpkgs.nixlore.dev>
References: <295255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295255#pullrequestreview-1930591942
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should enable the tests contained in the package.

add tests
```diff
diff --git a/pkgs/development/python-modules/cffconvert/default.nix b/pkgs/development/python-modules/cffconvert/default.nix
index 977947943207..9ca8fb492e5e 100644
--- a/pkgs/development/python-modules/cffconvert/default.nix
+++ b/pkgs/development/python-modules/cffconvert/default.nix
@@ -7,6 +7,8 @@
 , ruamel-yaml
 , pykwalify
 , jsonschema
+, pytestCheckHook
+, pytest-cov
 }:
 
 buildPythonPackage rec {
@@ -21,11 +23,11 @@ buildPythonPackage rec {
     hash = "sha256-/2qhWVNylrqPSf1KmuZQahzq+YH860cohVSfJsDm1BE=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     click
     requests
     ruamel-yaml
@@ -33,6 +35,24 @@ buildPythonPackage rec {
     jsonschema
   ];
 
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  checkInputs = [
+    # addopts uses --no-cov
+    pytest-cov
+  ];
+
+  disabledTestPaths = [
+    # requires network access
+    "tests/cli/test_rawify_url.py"
+  ];
+
+  pythonImportsCheckHook = [
+    "cffconvert"
+  ];
+
   meta = {
     changelog = "https://github.com/citation-file-format/cffconvert/blob/${src.rev}/CHANGELOG.md";
     description = "Command line program to validate and convert CITATION.cff files";
```
