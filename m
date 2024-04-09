From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.aws-sam-translator: refactor
Date: Tue, 09 Apr 2024 08:07:17 +0000
Message-ID: <302782.patch.3ced4643923f@nixpkgs.nixlore.dev>
In-Reply-To: <302782@nixpkgs.nixlore.dev>
References: <302782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302782/commits/3ced4643923f9745bd631e491eedf8f967547422
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aws-sam-translator/default.nix     | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aws-sam-translator/default.nix b/pkgs/development/python-modules/aws-sam-translator/default.nix
index eae9211ca8f1..2debc0b0248b 100644
--- a/pkgs/development/python-modules/aws-sam-translator/default.nix
+++ b/pkgs/development/python-modules/aws-sam-translator/default.nix
@@ -11,15 +11,16 @@
 , pytestCheckHook
 , pythonOlder
 , pyyaml
+, setuptools
 , typing-extensions
 }:
 
 buildPythonPackage rec {
   pname = "aws-sam-translator";
   version = "1.87.0";
-  format = "setuptools";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "aws";
@@ -33,7 +34,11 @@ buildPythonPackage rec {
     rm pytest.ini
   '';
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     boto3
     jsonschema
     pydantic
