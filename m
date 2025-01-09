From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.beartype: improve
Date: Thu, 09 Jan 2025 16:06:47 +0000
Message-ID: <372419.patch.69aceb6044a3@nixpkgs.nixlore.dev>
In-Reply-To: <372419@nixpkgs.nixlore.dev>
References: <372419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372419/commits/69aceb6044a3e91f00976939e98d2313979bfb87
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/beartype/default.nix        | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/beartype/default.nix b/pkgs/development/python-modules/beartype/default.nix
index 0059210356b9..a99da96fff26 100644
--- a/pkgs/development/python-modules/beartype/default.nix
+++ b/pkgs/development/python-modules/beartype/default.nix
@@ -2,9 +2,9 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  fetchFromGitHub,
   hatchling,
   pytestCheckHook,
-  pythonOlder,
   typing-extensions,
 }:
 
@@ -13,11 +13,11 @@ buildPythonPackage rec {
   version = "0.19.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-3kLfwbpcNxD95sMALjvSytI27U0qq+h2NFqwtCNKZXM=";
+  src = fetchFromGitHub {
+    owner = "beartype";
+    repo = "beartype";
+    tag = "v${version}";
+    hash = "sha256-uUwqgK7K8x61J7A6S/DGLJljSKABxsbOCsFBDtsameU=";
   };
 
   build-system = [ hatchling ];
@@ -29,11 +29,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "beartype" ];
 
-  meta = with lib; {
+  meta = {
     description = "Fast runtime type checking for Python";
     homepage = "https://github.com/beartype/beartype";
     changelog = "https://github.com/beartype/beartype/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ bcdarwin ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bcdarwin ];
   };
 }
