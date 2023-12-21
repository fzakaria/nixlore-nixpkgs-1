From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.s3transfer: 0.8.2 -> 0.9.0
Date: Thu, 21 Dec 2023 16:35:25 +0000
Message-ID: <275860.patch.052c6b0a1642@nixpkgs.nixlore.dev>
In-Reply-To: <275860@nixpkgs.nixlore.dev>
References: <275860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275860/commits/052c6b0a164241e9c2ce64ee149326c3fa7ef0b3
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/boto/s3transfer/compare/0.8.2...0.9.0

Changelog: https://github.com/boto/s3transfer/blob/0.9.0/CHANGELOG.rst
---
 .../python-modules/s3transfer/default.nix         | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/s3transfer/default.nix b/pkgs/development/python-modules/s3transfer/default.nix
index 0400ab4b8cd8..3488142a7981 100644
--- a/pkgs/development/python-modules/s3transfer/default.nix
+++ b/pkgs/development/python-modules/s3transfer/default.nix
@@ -2,6 +2,7 @@
 , botocore
 , buildPythonPackage
 , fetchFromGitHub
+, setuptools
 , pytestCheckHook
 , pythonOlder
 , stdenv
@@ -9,18 +10,20 @@
 
 buildPythonPackage rec {
   pname = "s3transfer";
-  version = "0.8.2";
-  format = "setuptools";
+  version = "0.9.0";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "boto";
     repo = pname;
-    rev = version;
-    hash = "sha256-sdoPjkZHN5wVCK9V6V+fkGvQvEQo2ABy2lqefEKfg6o=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-NdPvNvUTcWwcmoBJjWbj2wBiM1E3JKSpklCyllEqUH4=";
   };
 
+  nativeBuildInputs = [ setuptools ];
+
   propagatedBuildInputs = [ botocore ];
 
   nativeCheckInputs = [ pytestCheckHook ];
@@ -37,7 +40,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "s3transfer" ];
 
   passthru.optional-dependencies = {
-    crt = [ botocore.optional-dependencies.crt ];
+    crt = botocore.optional-dependencies.crt;
   };
 
   meta = with lib; {
