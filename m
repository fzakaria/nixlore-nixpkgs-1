From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awsebcli: 3.23.3 -> 3.24.1
Date: Fri, 30 May 2025 20:37:44 +0000
Message-ID: <412467.patch.b354e1cd3353@nixpkgs.nixlore.dev>
In-Reply-To: <412467@nixpkgs.nixlore.dev>
References: <412467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412467/commits/b354e1cd33538260a0be64093599fcc26fc7670c
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/aws/aws-elastic-beanstalk-cli/compare/3.23.3...3.24.1
(cherry picked from commit 9c0e393b2671598b09adea325ba828b3592146b7)
---
 pkgs/by-name/aw/awsebcli/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/awsebcli/package.nix b/pkgs/by-name/aw/awsebcli/package.nix
index efdbfd342a7d..0a3ae66ed8d5 100644
--- a/pkgs/by-name/aw/awsebcli/package.nix
+++ b/pkgs/by-name/aw/awsebcli/package.nix
@@ -25,14 +25,14 @@ in
 
 python.pkgs.buildPythonApplication rec {
   pname = "awsebcli";
-  version = "3.23.3";
+  version = "3.24.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "aws-elastic-beanstalk-cli";
     tag = version;
-    hash = "sha256-Jaj90NRCwaxRQQlB4s4Us+liYiNohpwRsHuvKM5WmbU=";
+    hash = "sha256-t6dqiC9zY3Apcc4F/x5c/QhsNKGBZxIY20a50wCEER8=";
   };
 
   pythonRelaxDeps = [
@@ -46,6 +46,7 @@ python.pkgs.buildPythonApplication rec {
   ];
 
   dependencies = with python.pkgs; [
+    packaging
     blessed
     botocore
     cement
@@ -53,6 +54,7 @@ python.pkgs.buildPythonApplication rec {
     pathspec
     pyyaml
     future
+    fabric
     requests
     semantic-version
     setuptools
