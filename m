From: "Iztok Fister Jr." <iztok@iztok.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.succulent: 0.3.4 -> 0.4.0
Date: Fri, 27 Sep 2024 13:23:59 +0000
Message-ID: <344876.patch.d0b0167ae8cf@nixpkgs.nixlore.dev>
In-Reply-To: <344876@nixpkgs.nixlore.dev>
References: <344876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344876/commits/d0b0167ae8cf8acba39d18c03dae8f90793adfa5
X-GitHub-Login: firefly-cpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/succulent/default.nix            | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/succulent/default.nix b/pkgs/development/python-modules/succulent/default.nix
index d756f3c7ac7e..87d63c8c1b68 100644
--- a/pkgs/development/python-modules/succulent/default.nix
+++ b/pkgs/development/python-modules/succulent/default.nix
@@ -4,17 +4,17 @@
   fetchFromGitHub,
   flask,
   lxml,
+  numpy,
   pandas,
   pyyaml,
   poetry-core,
   pytestCheckHook,
   pythonOlder,
-  xmltodict,
 }:
 
 buildPythonPackage rec {
   pname = "succulent";
-  version = "0.3.4";
+  version = "0.4.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -23,10 +23,13 @@ buildPythonPackage rec {
     owner = "firefly-cpp";
     repo = "succulent";
     rev = "refs/tags/${version}";
-    hash = "sha256-lU4M/ObX2mhHgYsc72zLp87g1lJ6ikfTeEojEdJwjGs=";
+    hash = "sha256-rD0qKYmWTu0LMRdWgul8OGp1FcczSY2/OxT8+oXO78E=";
   };
 
-  pythonRelaxDeps = [ "flask" ];
+  pythonRelaxDeps = [
+    "flask"
+    "numpy"
+  ];
 
   nativeBuildInputs = [
     poetry-core
@@ -35,9 +38,9 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     flask
     lxml
+    numpy
     pandas
     pyyaml
-    xmltodict
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
