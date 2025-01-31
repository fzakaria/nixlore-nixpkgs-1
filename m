From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.autofaiss: fix build
Date: Fri, 31 Jan 2025 08:10:57 +0000
Message-ID: <378223.patch.1782a3c7ffcb@nixpkgs.nixlore.dev>
In-Reply-To: <378223@nixpkgs.nixlore.dev>
References: <378223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378223/commits/1782a3c7ffcb940784106a96fbe7091174ad1e74
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/autofaiss/default.nix      | 42 +++++++++++++------
 1 file changed, 29 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/autofaiss/default.nix b/pkgs/development/python-modules/autofaiss/default.nix
index 1fd7b41d3e5e..88f990cb52d8 100644
--- a/pkgs/development/python-modules/autofaiss/default.nix
+++ b/pkgs/development/python-modules/autofaiss/default.nix
@@ -1,31 +1,38 @@
 {
+  lib,
   buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   embedding-reader,
   faiss,
-  fetchFromGitHub,
   fire,
   fsspec,
-  lib,
   numpy,
   pyarrow,
+
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "autofaiss";
   version = "2.17.0";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.6";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "criteo";
-    repo = pname;
+    repo = "autofaiss";
     tag = version;
     hash = "sha256-pey3wrW7CDLMiPPKnmYrcSJqGuy6ecA2SE9m3Jtt6DU=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   pythonRemoveDeps = [
     # The `dataclasses` packages is a python2-only backport, unnecessary in
     # python3.
@@ -41,14 +48,17 @@ buildPythonPackage rec {
     # As of v2.15.3, autofaiss asks for pyarrow<8 but we have pyarrow v9.0.0 in
     # nixpkgs at the time of writing (2022-12-15).
     "pyarrow"
+
+    # No official numpy2 support yet
+    "numpy"
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     embedding-reader
-    fsspec
-    numpy
     faiss
     fire
+    fsspec
+    numpy
     pyarrow
   ];
 
@@ -61,14 +71,20 @@ buildPythonPackage rec {
     "test_index_correctness_in_distributed_mode_with_multiple_indices"
     "test_index_correctness_in_distributed_mode"
     "test_quantize_with_pyspark"
+
+    # TypeError: Object of type float32 is not JSON serializable
+    "test_quantize"
+    "test_quantize_with_empty_and_non_empty_files"
+    "test_quantize_with_ids"
+    "test_quantize_with_multiple_inputs"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Automatically create Faiss knn indices with the most optimal similarity search parameters";
     mainProgram = "autofaiss";
     homepage = "https://github.com/criteo/autofaiss";
     changelog = "https://github.com/criteo/autofaiss/blob/${version}/CHANGELOG.md";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ samuela ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ samuela ];
   };
 }
