From: "Paul Scarrone" <paul@scarrone.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-sam-cli: from 1.90 -> 1.98
Date: Mon, 16 Oct 2023 00:20:10 +0000
Message-ID: <261301.patch.ee8a7accf156@nixpkgs.nixlore.dev>
In-Reply-To: <261301@nixpkgs.nixlore.dev>
References: <261301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261301/commits/ee8a7accf156e3c1bde14f21f6acfc14ccec133f
X-GitHub-Login: ninjapanzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to a bug in sam-cli below 1.98 `sam init` will fail due to template architecture.
---
 .../development/tools/aws-sam-cli/default.nix | 47 +++++++++++--------
 1 file changed, 28 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
index 311e44051d62..c5075f2c889e 100644
--- a/pkgs/development/tools/aws-sam-cli/default.nix
+++ b/pkgs/development/tools/aws-sam-cli/default.nix
@@ -2,17 +2,34 @@
 , python3
 , fetchPypi
 , enableTelemetry ? false
+, testers
+, aws-sam-cli
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "aws-sam-cli";
-  version = "1.90.0";
+  version = "1.98.0";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-JXUfc37O6cTTOCTTtWE05m+GR4iDyBsmRPyXoTRxFmo=";
+    hash = "sha256-T7Tywkzrf7htXbJccUzLxfQPp6Kk9mQgI5ZlPOOmOX4=";
   };
 
+  pythonRelaxDeps = [
+    "aws-lambda-builders"
+    "aws-sam-translator"
+    "boto3"
+    "cfn-lint"
+    "click"
+    "docker"
+    "jsonschema"
+    "rich"
+    "click"
+    "tomlkit"
+    "tzlocal"
+    "watchdog"
+  ];
+
   propagatedBuildInputs = with python3.pkgs; [
     aws-lambda-builders
     aws-sam-translator
@@ -26,6 +43,7 @@ python3.pkgs.buildPythonApplication rec {
     pyopenssl
     pyyaml
     rich
+    click
     ruamel-yaml
     serverlessrepo
     tomlkit
@@ -39,28 +57,19 @@ python3.pkgs.buildPythonApplication rec {
     wrapProgram $out/bin/sam --set  SAM_CLI_TELEMETRY 0
   '';
 
-  postPatch = ''
-    substituteInPlace requirements/base.txt \
-      --replace 'PyYAML>=' 'PyYAML>=5.4.1 #' \
-      --replace "aws_lambda_builders==" "aws_lambda_builders>=" \
-      --replace 'aws-sam-translator==1.70.0' 'aws-sam-translator>=1.60.1' \
-      --replace 'boto3>=' 'boto3>=1.26.79 #' \
-      --replace 'cfn-lint~=0.77.9' 'cfn-lint~=0.73.2' \
-      --replace "cookiecutter~=" "cookiecutter>=" \
-      --replace 'docker~=6.1.0' 'docker~=6.0.1' \
-      --replace 'ruamel_yaml~=0.17.32' 'ruamel_yaml~=0.17.21' \
-      --replace 'tomlkit==0.11.8' 'tomlkit>=0.11.8' \
-      --replace 'typing_extensions~=4.4.0' 'typing_extensions~=4.4' \
-      --replace 'tzlocal==3.0' 'tzlocal>=3.0' \
-      --replace 'watchdog==' 'watchdog>=2.1.2 #'
-  '';
-
   doCheck = false;
 
+  passthru = {
+    tests.version = testers.testVersion {
+      package = aws-sam-cli;
+      command = "sam --version";
+    };
+  };
+
   meta = with lib; {
     description = "CLI tool for local development and testing of Serverless applications";
     homepage = "https://github.com/awslabs/aws-sam-cli";
-    changelog = "https://github.com/aws/aws-sam-cli/releases/tag/v${version}";
+    changelog = "https://github.com/awslabs/aws-sam-cli/releases/tag/v${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ lo1tuma ];
   };
