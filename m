From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.mypy-boto3-builder: 8.9.2 -> 8.10.1
Date: Tue, 01 Apr 2025 21:14:56 +0000
Message-ID: <395300.patch.3eac5d4f4806@nixpkgs.nixlore.dev>
In-Reply-To: <395300@nixpkgs.nixlore.dev>
References: <395300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395300/commits/3eac5d4f480634a464309975d8250cbfa7de177d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: youtype/mypy_boto3_builder@refs/tags/8.9.2...8.10.1

Changelog: https://github.com/youtype/mypy_boto3_builder/releases/tag/8.10.1
---
 .../mypy-boto3-builder/default.nix            | 27 +++++++++----------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3-builder/default.nix b/pkgs/development/python-modules/mypy-boto3-builder/default.nix
index 4f56c5d2b0de..7934c59e2401 100644
--- a/pkgs/development/python-modules/mypy-boto3-builder/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3-builder/default.nix
@@ -1,32 +1,28 @@
 {
   lib,
-  buildPythonPackage,
-  pythonOlder,
-  fetchFromGitHub,
-
-  # dependencies
   boto3,
   botocore,
+  buildPythonPackage,
+  fetchFromGitHub,
   jinja2,
   loguru,
   mdformat,
   packaging,
   prompt-toolkit,
+  pytest-mock,
+  pytestCheckHook,
+  pythonOlder,
   questionary,
+  requests-mock,
   requests,
   ruff,
   setuptools,
-
-  # tests
-  pytest-mock,
-  pytestCheckHook,
-  requests-mock,
   versionCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "mypy-boto3-builder";
-  version = "8.9.2";
+  version = "8.10.1";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -35,14 +31,16 @@ buildPythonPackage rec {
     owner = "youtype";
     repo = "mypy_boto3_builder";
     tag = version;
-    hash = "sha256-5BWwCEf1kz3l04b+nkPlX6fMUxTdBVyj7pYlAHqD02o=";
+    hash = "sha256-2XWFmmTkT5LpGqzHK3h8KeqQXP1+nwNEPeGHt/gowRo=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail 'version = "8.9.1"' 'version = "${version}"'
+      --replace-fail 'version = "8.10.0"' 'version = "${version}"'
   '';
 
+  build-system = [ setuptools ];
+
   dependencies = [
     boto3
     botocore
@@ -63,6 +61,7 @@ buildPythonPackage rec {
     requests-mock
     versionCheckHook
   ];
+
   versionCheckProgramArg = [ "--version" ];
 
   pythonImportsCheck = [ "mypy_boto3_builder" ];
@@ -76,7 +75,7 @@ buildPythonPackage rec {
     description = "Type annotations builder for boto3";
     homepage = "https://github.com/youtype/mypy_boto3_builder";
     changelog = "https://github.com/youtype/mypy_boto3_builder/releases/tag/${version}";
-    license = with lib.licenses; [ bsd3 ];
+    license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "mypy_boto3_builder";
   };
