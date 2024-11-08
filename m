From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] python313Packagese.cattrs: disable failing tests, modernize
Date: Fri, 08 Nov 2024 22:49:03 +0000
Message-ID: <354627.patch.052de9f5973b@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627/commits/052de9f5973b3a2014622465c33f6a207e5bdde6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cattrs/default.nix         | 37 ++++++++++---------
 1 file changed, 19 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/cattrs/default.nix b/pkgs/development/python-modules/cattrs/default.nix
index b3bd55484b0f..edf8becd02fb 100644
--- a/pkgs/development/python-modules/cattrs/default.nix
+++ b/pkgs/development/python-modules/cattrs/default.nix
@@ -16,6 +16,7 @@
   orjson,
   pytest-xdist,
   pytestCheckHook,
+  pythonAtLeast,
   pythonOlder,
   pyyaml,
   tomlkit,
@@ -55,12 +56,12 @@ buildPythonPackage rec {
     })
   ];
 
-  nativeBuildInputs = [
+  build-system = [
     hatchling
     hatch-vcs
   ];
 
-  propagatedBuildInputs =
+  dependencies =
     [ attrs ]
     ++ lib.optionals (pythonOlder "3.11") [
       exceptiongroup
@@ -85,10 +86,10 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace "-l --benchmark-sort=fullname --benchmark-warmup=true --benchmark-warmup-iterations=5  --benchmark-group-by=fullname" ""
+      --replace-fail "-l --benchmark-sort=fullname --benchmark-warmup=true --benchmark-warmup-iterations=5  --benchmark-group-by=fullname" ""
     substituteInPlace tests/test_preconf.py \
-      --replace "from orjson import dumps as orjson_dumps" "" \
-      --replace "from orjson import loads as orjson_loads" ""
+      --replace-fail "from orjson import dumps as orjson_dumps" "" \
+      --replace-fail "from orjson import loads as orjson_loads" ""
   '';
 
   preCheck = ''
@@ -97,21 +98,21 @@ buildPythonPackage rec {
 
   disabledTestPaths = [
     # Don't run benchmarking tests
-    "bench/test_attrs_collections.py"
-    "bench/test_attrs_nested.py"
-    "bench/test_attrs_primitives.py"
-    "bench/test_primitives.py"
+    "bench"
   ];
 
-  disabledTests = [
-    # orjson is not available as it requires Rust nightly features to compile its requirements
-    "test_orjson"
-    # tomlkit is pinned to an older version and newer versions raise InvalidControlChar exception
-    "test_tomlkit"
-    # msgspec causes a segmentation fault for some reason
-    "test_simple_classes"
-    "test_msgspec_json_converter"
-  ];
+  disabledTests =
+    [
+      # orjson is not available as it requires Rust nightly features to compile its requirements
+      "test_orjson"
+      # msgspec causes a segmentation fault for some reason
+      "test_simple_classes"
+      "test_msgspec_json_converter"
+    ]
+    ++ lib.optionals (pythonAtLeast "3.13") [
+      # https://github.com/python-attrs/cattrs/pull/543
+      "test_unstructure_deeply_nested_generics_list"
+    ];
 
   pythonImportsCheck = [ "cattr" ];
 
