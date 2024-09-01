From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.boto3: 1.34.131 -> 1.35.10
Date: Sun, 01 Sep 2024 15:19:16 +0000
Message-ID: <338831.patch.4d5a6572f0e6@nixpkgs.nixlore.dev>
In-Reply-To: <338831@nixpkgs.nixlore.dev>
References: <338831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338831/commits/4d5a6572f0e6ebcd652881fedc14cf3b537a6d2c
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/boto/boto3/compare/1.34.131...1.35.10
---
 pkgs/development/python-modules/boto3/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/boto3/default.nix b/pkgs/development/python-modules/boto3/default.nix
index f6998d6400a2..4e72ca57f1a5 100644
--- a/pkgs/development/python-modules/boto3/default.nix
+++ b/pkgs/development/python-modules/boto3/default.nix
@@ -25,13 +25,16 @@ buildPythonPackage rec {
     hash = "sha256-fiUguOzNF9T3CcGD1mYl2b5QFbvBG8wNOd3Or2NR66E=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
   ];
 
-  pythonRelaxDeps = [ "s3transfer" ];
+  pythonRelaxDeps = [
+    "botocore"
+    "s3transfer"
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     botocore
     jmespath
     s3transfer
