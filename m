From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mypy-boto3-builder: 8.8.0 -> 8.9.2
Date: Fri, 21 Feb 2025 10:23:45 +0000
Message-ID: <383883.patch.e1bf200e1644@nixpkgs.nixlore.dev>
In-Reply-To: <383883@nixpkgs.nixlore.dev>
References: <383883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383883/commits/e1bf200e1644dedeb3f170744db22545d884416a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/youtype/mypy_boto3_builder/compare/refs/tags/8.8.0...8.9.2

Changelog: https://github.com/youtype/mypy_boto3_builder/releases/tag/8.9.2
---
 .../mypy-boto3-builder/default.nix            | 63 ++++++++++---------
 1 file changed, 34 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3-builder/default.nix b/pkgs/development/python-modules/mypy-boto3-builder/default.nix
index 18c0979b423d..4f56c5d2b0de 100644
--- a/pkgs/development/python-modules/mypy-boto3-builder/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3-builder/default.nix
@@ -1,30 +1,32 @@
 {
   lib,
-  black,
-  boto3,
   buildPythonPackage,
-  cryptography,
+  pythonOlder,
   fetchFromGitHub,
-  isort,
+
+  # dependencies
+  boto3,
+  botocore,
   jinja2,
-  md-toc,
+  loguru,
   mdformat,
-  newversion,
-  pip,
-  poetry-core,
-  pyparsing,
+  packaging,
+  prompt-toolkit,
+  questionary,
+  requests,
+  ruff,
+  setuptools,
+
+  # tests
   pytest-mock,
   pytestCheckHook,
-  pythonOlder,
   requests-mock,
-  ruff,
-  setuptools,
-  typing-extensions,
+  versionCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "mypy-boto3-builder";
-  version = "8.8.0";
+  version = "8.9.2";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -33,32 +35,35 @@ buildPythonPackage rec {
     owner = "youtype";
     repo = "mypy_boto3_builder";
     tag = version;
-    hash = "sha256-aDQ+zznHS0EyanmasT1wOtw0jgo6SYGlR6132XXmqTc=";
+    hash = "sha256-5BWwCEf1kz3l04b+nkPlX6fMUxTdBVyj7pYlAHqD02o=";
   };
 
-  build-system = [ poetry-core ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'version = "8.9.1"' 'version = "${version}"'
+  '';
 
   dependencies = [
-    black
     boto3
-    cryptography
-    isort
+    botocore
     jinja2
-    md-toc
+    loguru
     mdformat
-    newversion
-    pip
-    pyparsing
+    packaging
+    prompt-toolkit
+    questionary
+    requests
     ruff
     setuptools
-    typing-extensions
   ];
 
   nativeCheckInputs = [
     pytest-mock
-    requests-mock
     pytestCheckHook
+    requests-mock
+    versionCheckHook
   ];
+  versionCheckProgramArg = [ "--version" ];
 
   pythonImportsCheck = [ "mypy_boto3_builder" ];
 
@@ -67,12 +72,12 @@ buildPythonPackage rec {
     "TestBotocoreChangelogChangelog"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Type annotations builder for boto3";
     homepage = "https://github.com/youtype/mypy_boto3_builder";
-    changelog = "https://github.com/youtype/mypy_boto3_builder/releases/tag/${src.tag}";
-    license = with licenses; [ bsd3 ];
-    maintainers = with maintainers; [ fab ];
+    changelog = "https://github.com/youtype/mypy_boto3_builder/releases/tag/${version}";
+    license = with lib.licenses; [ bsd3 ];
+    maintainers = with lib.maintainers; [ fab ];
     mainProgram = "mypy_boto3_builder";
   };
 }
