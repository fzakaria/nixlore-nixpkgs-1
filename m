From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pymilvus: 2.5.3 -> 2.5.4
Date: Sun, 09 Feb 2025 18:06:08 +0000
Message-ID: <380690.patch.01858fd16adc@nixpkgs.nixlore.dev>
In-Reply-To: <380690@nixpkgs.nixlore.dev>
References: <380690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380690/commits/01858fd16adc825e2397f6602d26213ed179fe01
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/milvus-io/pymilvus/compare/refs/tags/v2.5.3...v2.5.4

Changelog: https://github.com/milvus-io/pymilvus/releases/tag/v2.5.4
---
 .../python-modules/pymilvus/default.nix       | 77 +++++++++++--------
 1 file changed, 45 insertions(+), 32 deletions(-)

diff --git a/pkgs/development/python-modules/pymilvus/default.nix b/pkgs/development/python-modules/pymilvus/default.nix
index 4c8dd8910ab5..dea3dd58b80f 100644
--- a/pkgs/development/python-modules/pymilvus/default.nix
+++ b/pkgs/development/python-modules/pymilvus/default.nix
@@ -1,75 +1,88 @@
 {
   lib,
   buildPythonPackage,
-  environs,
   fetchFromGitHub,
+
+  # build-system
   gitpython,
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
   grpcio,
-  grpcio-testing,
-  minio,
-  mmh3,
+  # milvus-lite, (unpackaged)
   pandas,
-  pyarrow,
-  pytestCheckHook,
-  pythonOlder,
-  requests,
-  scikit-learn,
-  setuptools-scm,
+  protobuf,
+  python-dotenv,
   ujson,
-  wheel,
+
+  # tests
+  grpcio-testing,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "pymilvus";
-  version = "2.5.3";
+  version = "2.5.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "milvus-io";
     repo = "pymilvus";
     tag = "v${version}";
-    hash = "sha256-oWuaxiiwheJ7lGPN+nUOGuJLgoZORDmM8h8ND6D3uII=";
+    hash = "sha256-w7ZsBXmmkCp3K+YaitZXPHK5pxh/dSJm8aR7xM0VrfU=";
   };
 
+  build-system = [
+    gitpython
+    setuptools
+    setuptools-scm
+  ];
+
   pythonRelaxDeps = [
-    "environs"
     "grpcio"
   ];
 
-  nativeBuildInputs = [
-    gitpython
-    setuptools-scm
-    wheel
+  pythonRemoveDeps = [
+    "milvus-lite"
   ];
 
-  propagatedBuildInputs = [
-    environs
+  dependencies = [
     grpcio
-    minio
-    mmh3
+    # milvus-lite
     pandas
-    pyarrow
-    requests
+    protobuf
+    python-dotenv
+    setuptools
     ujson
   ];
 
   nativeCheckInputs = [
     grpcio-testing
     pytestCheckHook
-    scikit-learn
+    # scikit-learn
   ];
 
   pythonImportsCheck = [ "pymilvus" ];
 
-  disabledTests = [ "test_get_commit" ];
+  disabledTests = [
+    # Tries to read .git
+    "test_get_commit"
+
+    # milvus-lite is not packaged
+    "test_milvus_lite"
+  ];
+
+  disabledTestPaths = [
+    # pymilvus.exceptions.MilvusException: <MilvusException: (code=2, message=Fail connecting to server on localhost:19530, illegal connection params or server unavailable)>
+    "examples/test_bitmap_index.py"
+  ];
 
-  meta = with lib; {
+  meta = {
     description = "Python SDK for Milvus";
     homepage = "https://github.com/milvus-io/pymilvus";
-    changelog = "https://github.com/milvus-io/pymilvus/releases/tag/${src.tag}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ happysalada ];
+    changelog = "https://github.com/milvus-io/pymilvus/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ happysalada ];
   };
 }
