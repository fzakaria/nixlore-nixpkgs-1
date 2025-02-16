From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.monty: cleanup & add missing test dependency
Date: Sun, 16 Feb 2025 21:17:34 +0000
Message-ID: <382662.patch.d2d3838cc38d@nixpkgs.nixlore.dev>
In-Reply-To: <382662@nixpkgs.nixlore.dev>
References: <382662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382662/commits/d2d3838cc38ddab1711f00d25683cb7873d16441
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/monty/default.nix          | 98 +++++++++++++------
 1 file changed, 67 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/python-modules/monty/default.nix b/pkgs/development/python-modules/monty/default.nix
index be3eda233ebc..64ab80d9e38c 100644
--- a/pkgs/development/python-modules/monty/default.nix
+++ b/pkgs/development/python-modules/monty/default.nix
@@ -2,18 +2,37 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  msgpack,
-  numpy,
-  pandas,
-  pydantic,
-  pymongo,
-  pytestCheckHook,
   pythonOlder,
-  ruamel-yaml,
+
+  # build-system
   setuptools,
   setuptools-scm,
+
+  # dependencies
+  msgpack,
+  ruamel-yaml,
+
+  # optional-dependencies
+  coverage,
+  pymongo,
+  pytest,
+  pytest-cov,
+  types-requests,
+  sphinx,
+  sphinx-rtd-theme,
+  orjson,
+  pandas,
+  pydantic,
+  pint,
   torch,
   tqdm,
+  invoke,
+  requests,
+
+  # tests
+  ipython,
+  numpy,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -21,8 +40,6 @@ buildPythonPackage rec {
   version = "2025.1.9";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "materialsvirtuallab";
     repo = "monty";
@@ -30,44 +47,63 @@ buildPythonPackage rec {
     hash = "sha256-+9nxuvrtl04Fb+GQJUn+fxg4sq1pXK59UkUTkKH16YQ=";
   };
 
-  postPatch = ''
-    substituteInPlace tests/test_os.py \
-      --replace 'self.assertEqual("/usr/bin/find", which("/usr/bin/find"))' '#'
-  '';
-
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     msgpack
     ruamel-yaml
-    tqdm
   ];
 
+  optional-dependencies = rec {
+    ci = [
+      coverage
+      pymongo
+      pytest
+      pytest-cov
+      types-requests
+    ] ++ optional;
+    dev = [ ipython ];
+    docs = [
+      sphinx
+      sphinx-rtd-theme
+    ];
+    json =
+      [
+        orjson
+        pandas
+        pydantic
+        pymongo
+      ]
+      ++ lib.optionals (pythonOlder "3.13") [
+        pint
+        torch
+      ];
+    multiprocessing = [ tqdm ];
+    optional = dev ++ json ++ multiprocessing ++ serialization;
+    serialization = [ msgpack ];
+    task = [
+      invoke
+      requests
+    ];
+  };
+
   nativeCheckInputs = [
+    ipython
     numpy
     pandas
     pydantic
     pymongo
     pytestCheckHook
     torch
+    tqdm
   ];
 
   pythonImportsCheck = [ "monty" ];
 
-  disabledTests = [
-    # Test file was removed and re-added after 2022.9.9
-    "test_reverse_readfile_gz"
-    "test_Path_objects"
-    "test_zopen"
-    "test_zpath"
-    # flaky, precision/rounding error
-    "TestJson.test_datetime"
-  ];
-
-  meta = with lib; {
+  meta = {
     description = "Serves as a complement to the Python standard library by providing a suite of tools to solve many common problems";
     longDescription = "
       Monty implements supplementary useful functions for Python that are not part of the
@@ -75,8 +111,8 @@ buildPythonPackage rec {
       patterns such as singleton and cached_class, and many more.
     ";
     homepage = "https://github.com/materialsvirtuallab/monty";
-    changelog = "https://github.com/materialsvirtuallab/monty/releases/tag/${src.tag}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ psyanticy ];
+    changelog = "https://github.com/materialsvirtuallab/monty/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ psyanticy ];
   };
 }
