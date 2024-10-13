From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.sagemaker: 2.232.1 -> 2.232.2
Date: Sun, 13 Oct 2024 16:50:30 +0000
Message-ID: <348307.patch.59adbcdfb508@nixpkgs.nixlore.dev>
In-Reply-To: <348307@nixpkgs.nixlore.dev>
References: <348307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348307/commits/59adbcdfb5086dd0ba2c571a44ac93ae846ed582
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aws/sagemaker-python-sdk/compare/refs/tags/v2.232.1...v2.232.2

Changelog: https://github.com/aws/sagemaker-python-sdk/blob/v2.232.2/CHANGELOG.md
---
 .../python-modules/sagemaker/default.nix      | 21 +++++--------------
 1 file changed, 5 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/sagemaker/default.nix b/pkgs/development/python-modules/sagemaker/default.nix
index 7c3b26cbb25c..582ddd93f0f2 100644
--- a/pkgs/development/python-modules/sagemaker/default.nix
+++ b/pkgs/development/python-modules/sagemaker/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
 
   # build-system
   hatchling,
@@ -25,6 +24,7 @@
   pyyaml,
   requests,
   sagemaker-core,
+  sagemaker-mlflow,
   schema,
   smdebug-rulesconfig,
   tblib,
@@ -38,29 +38,16 @@
 
 buildPythonPackage rec {
   pname = "sagemaker";
-  version = "2.232.1";
+  version = "2.232.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "sagemaker-python-sdk";
     rev = "refs/tags/v${version}";
-    hash = "sha256-I+iZKx1CnZIGYgYuYhhs8BnY84KPyKOGw8M0He26DGU=";
+    hash = "sha256-q0JxQi1kUnp5L/hexxpGhR4t0v53l8iVuc9H6N0K6Y4=";
   };
 
-  patches = [
-    # Distutils removal, fix build with python 3.12
-    # https://github.com/aws/sagemaker-python-sdk/pull/4544
-    (fetchpatch {
-      url = "https://github.com/aws/sagemaker-python-sdk/commit/84447ba59e544c810aeb842fd058e20d89e3fc74.patch";
-      hash = "sha256-B8Q18ViB7xYy1F5LoL1NvXj2lnFPgt+C9wssSODyAXM=";
-    })
-    (fetchpatch {
-      url = "https://github.com/aws/sagemaker-python-sdk/commit/e9e08a30cb42d4b2d7299c1c4b42d680a8c78110.patch";
-      hash = "sha256-uGPtXSXfeaIvt9kkZZKQDuiZfoRgw3teffuxai1kKlY=";
-    })
-  ];
-
   build-system = [
     hatchling
   ];
@@ -69,6 +56,7 @@ buildPythonPackage rec {
     "boto3"
     "cloudpickle"
     "importlib-metadata"
+    "protobuf"
   ];
 
   dependencies = [
@@ -89,6 +77,7 @@ buildPythonPackage rec {
     pyyaml
     requests
     sagemaker-core
+    sagemaker-mlflow
     schema
     smdebug-rulesconfig
     tblib
