From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] python312Packages.streamz: cleanup
Date: Tue, 11 Feb 2025 06:46:31 +0000
Message-ID: <381082.patch.5189b14037c1@nixpkgs.nixlore.dev>
In-Reply-To: <381082@nixpkgs.nixlore.dev>
References: <381082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381082/commits/5189b14037c1f587201c160c6d889a632288a726
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/streamz/default.nix        | 58 ++++++++-----------
 1 file changed, 24 insertions(+), 34 deletions(-)

diff --git a/pkgs/development/python-modules/streamz/default.nix b/pkgs/development/python-modules/streamz/default.nix
index eea52b8fa8f2..4a4e8855d22a 100644
--- a/pkgs/development/python-modules/streamz/default.nix
+++ b/pkgs/development/python-modules/streamz/default.nix
@@ -1,23 +1,24 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
-  fetchPypi,
+  fetchFromGitHub,
+
+  # build-system
   setuptools,
-  confluent-kafka,
-  dask,
-  dask-expr,
-  distributed,
-  flaky,
-  graphviz,
-  networkx,
-  pytest-asyncio,
-  pytestCheckHook,
-  requests,
+
+  # dependencies
   six,
   toolz,
   tornado,
   zict,
+
+  # tests
+  dask,
+  distributed,
+  flaky,
+  pandas,
+  pyarrow,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -25,17 +26,16 @@ buildPythonPackage rec {
   version = "0.6.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-VXfWkEwuxInBQVQJV3IQXgGVRkiBmYfUZCBMbjyWNPM=";
+  src = fetchFromGitHub {
+    owner = "python-streamz";
+    repo = "streamz";
+    tag = version;
+    hash = "sha256-lSb3gl+TSIzz4BZzxH8zXu74HvzSntOAoVQUUJKIEvA=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
-    networkx
     six
     toolz
     tornado
@@ -43,15 +43,12 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    confluent-kafka
     dask
-    dask-expr
     distributed
     flaky
-    graphviz
-    pytest-asyncio
+    pandas
+    pyarrow
     pytestCheckHook
-    requests
   ];
 
   pythonImportsCheck = [ "streamz" ];
@@ -63,24 +60,17 @@ buildPythonPackage rec {
     "test_partition_then_scatter_sync"
     "test_sync"
     "test_sync_2"
-    # Test fail in the sandbox
-    "test_tcp_async"
-    "test_tcp"
-    "test_partition_timeout"
+
     # Tests are flaky
-    "test_from_iterable"
     "test_buffer"
   ];
 
-  disabledTestPaths = [
-    # Disable kafka tests
-    "streamz/tests/test_kafka.py"
-  ];
+  __darwinAllowLocalNetworking = true;
 
-  meta = with lib; {
+  meta = {
     description = "Pipelines to manage continuous streams of data";
     homepage = "https://github.com/python-streamz/streamz";
-    license = licenses.bsd3;
+    license = lib.licenses.bsd3;
     maintainers = [ ];
   };
 }
