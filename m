From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.sagemaker: 2.224.1 -> 2.232.1
Date: Thu, 03 Oct 2024 11:12:51 +0000
Message-ID: <346142.patch.a6ec07313174@nixpkgs.nixlore.dev>
In-Reply-To: <346142@nixpkgs.nixlore.dev>
References: <346142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346142/commits/a6ec07313174d4152c0b428e862e00b7be8e5d2e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aws/sagemaker-python-sdk/compare/refs/tags/v2.224.1...v2.232.1

Changelog: https://github.com/aws/sagemaker-python-sdk/blob/v2.232.1/CHANGELOG.md
---
 .../python-modules/sagemaker/default.nix      | 66 ++++++++++---------
 1 file changed, 36 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/python-modules/sagemaker/default.nix b/pkgs/development/python-modules/sagemaker/default.nix
index 7dfe98f36a55..7c3b26cbb25c 100644
--- a/pkgs/development/python-modules/sagemaker/default.nix
+++ b/pkgs/development/python-modules/sagemaker/default.nix
@@ -1,47 +1,51 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
   fetchpatch,
-  setuptools,
+
+  # build-system
+  hatchling,
+
+  # dependencies
   attrs,
   boto3,
   cloudpickle,
+  docker,
   google-pasta,
-  numpy,
-  protobuf,
-  smdebug-rulesconfig,
   importlib-metadata,
+  jsonschema,
+  numpy,
   packaging,
   pandas,
   pathos,
-  schema,
-  pyyaml,
-  jsonschema,
   platformdirs,
-  tblib,
-  urllib3,
+  protobuf,
+  psutil,
+  pyyaml,
   requests,
-  docker,
+  sagemaker-core,
+  schema,
+  smdebug-rulesconfig,
+  tblib,
   tqdm,
-  psutil,
+  urllib3,
+
+  # optional-dependencies
   scipy,
   accelerate,
 }:
 
 buildPythonPackage rec {
   pname = "sagemaker";
-  version = "2.224.1";
+  version = "2.232.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "aws";
     repo = "sagemaker-python-sdk";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Kc66sygHGFqMvSY7rACb62wJEJesnN4KDmtYZLIOsqc=";
+    hash = "sha256-I+iZKx1CnZIGYgYuYhhs8BnY84KPyKOGw8M0He26DGU=";
   };
 
   patches = [
@@ -58,10 +62,11 @@ buildPythonPackage rec {
   ];
 
   build-system = [
-    setuptools
+    hatchling
   ];
 
   pythonRelaxDeps = [
+    "boto3"
     "cloudpickle"
     "importlib-metadata"
   ];
@@ -70,24 +75,25 @@ buildPythonPackage rec {
     attrs
     boto3
     cloudpickle
+    docker
     google-pasta
-    numpy
-    protobuf
-    smdebug-rulesconfig
     importlib-metadata
+    jsonschema
+    numpy
     packaging
     pandas
     pathos
-    schema
-    pyyaml
-    jsonschema
     platformdirs
-    tblib
-    urllib3
+    protobuf
+    psutil
+    pyyaml
     requests
-    docker
+    sagemaker-core
+    schema
+    smdebug-rulesconfig
+    tblib
     tqdm
-    psutil
+    urllib3
   ];
 
   doCheck = false; # many test dependencies are not available in nixpkgs
@@ -108,11 +114,11 @@ buildPythonPackage rec {
     # feature-processor = [ pyspark sagemaker-feature-store-pyspark ]; # not available in nixpkgs
   };
 
-  meta = with lib; {
+  meta = {
     description = "Library for training and deploying machine learning models on Amazon SageMaker";
     homepage = "https://github.com/aws/sagemaker-python-sdk/";
     changelog = "https://github.com/aws/sagemaker-python-sdk/blob/v${version}/CHANGELOG.md";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ nequissimus ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nequissimus ];
   };
 }
