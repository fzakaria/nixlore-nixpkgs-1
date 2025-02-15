From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] awscli: 1.36.40 -> 1.37.21
Date: Sat, 15 Feb 2025 02:21:04 +0000
Message-ID: <382202.patch.06deeb63dc93@nixpkgs.nixlore.dev>
In-Reply-To: <382202@nixpkgs.nixlore.dev>
References: <382202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382202/commits/06deeb63dc93fa1a9233dded32b94641596893aa
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/aws/aws-cli/blob/1.37.21/CHANGELOG.rst
---
 pkgs/by-name/aw/awscli/package.nix | 32 ++++++++++++++++--------------
 1 file changed, 17 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/aw/awscli/package.nix b/pkgs/by-name/aw/awscli/package.nix
index 73925189d362..daa7e88c83e9 100644
--- a/pkgs/by-name/aw/awscli/package.nix
+++ b/pkgs/by-name/aw/awscli/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
-  python3,
-  fetchPypi,
+  python3Packages,
+  fetchFromGitHub,
   groff,
   less,
   nix-update-script,
@@ -10,36 +10,38 @@
 }:
 
 let
-  self = python3.pkgs.buildPythonApplication rec {
+  self = python3Packages.buildPythonApplication rec {
     pname = "awscli";
     # N.B: if you change this, change botocore and boto3 to a matching version too
     # check e.g. https://github.com/aws/aws-cli/blob/1.33.21/setup.py
-    version = "1.36.40";
+    version = "1.37.21";
     pyproject = true;
 
-    src = fetchPypi {
-      inherit pname version;
-      hash = "sha256-4qiPiNwW1cDyY3mv1vJUCX5T6LNMghZOWfQWXbbubfo=";
+    src = fetchFromGitHub {
+      owner = "aws";
+      repo = "aws-cli";
+      tag = version;
+      hash = "sha256-gKRWhOhZjGhPVIG6KgCyDqxuyBGbaS8bHD7vnJ4gA+o=";
     };
 
     pythonRelaxDeps = [
       # botocore must not be relaxed
-      "colorama"
       "docutils"
       "rsa"
     ];
 
-    build-system = [
-      python3.pkgs.setuptools
+    build-system = with python3Packages; [
+      setuptools
     ];
 
-    dependencies = with python3.pkgs; [
+    dependencies = with python3Packages; [
       botocore
+      docutils
       s3transfer
+      pyyaml
       colorama
-      docutils
       rsa
-      pyyaml
+
       groff
       less
     ];
@@ -59,14 +61,14 @@ let
     installCheckPhase = ''
       runHook preInstallCheck
 
-      $out/bin/aws --version | grep "${python3.pkgs.botocore.version}"
+      $out/bin/aws --version | grep "${python3Packages.botocore.version}"
       $out/bin/aws --version | grep "${version}"
 
       runHook postInstallCheck
     '';
 
     passthru = {
-      python = python3; # for aws_shell
+      python = python3Packages.python; # for aws_shell
       updateScript = nix-update-script {
         extraArgs = [ "--version=skip" ];
       };
