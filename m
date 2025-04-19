From: "CharredLee" <31701136+CharredLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fix meta info, move build dependencies
Date: Sat, 19 Apr 2025 22:44:04 +0000
Message-ID: <400191.patch.c26204cc5291@nixpkgs.nixlore.dev>
In-Reply-To: <400191@nixpkgs.nixlore.dev>
References: <400191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400191/commits/c26204cc52919182fc3767d103876bb435b57d54
X-GitHub-Login: 658060
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xgi/default.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/xgi/default.nix b/pkgs/development/python-modules/xgi/default.nix
index fe54bd5dcbb9..5e6784d82c0e 100644
--- a/pkgs/development/python-modules/xgi/default.nix
+++ b/pkgs/development/python-modules/xgi/default.nix
@@ -20,7 +20,7 @@
 buildPythonPackage rec {
   pname = "xgi";
   version = "0.10";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.10";
 
@@ -29,13 +29,16 @@ buildPythonPackage rec {
     hash = "sha256-0QchgZ1Egcx5/8vSJPGLlN13A0KC+Q3dbAhWVB77Hdk=";
   };
 
-  nativeBuildInputs = [
-    hatchling
+  build-system = [
     setuptools
+    hatchling
+  ];
+
+  nativeBuildInputs = [
     wheel
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     matplotlib
     networkx
     numpy
@@ -56,12 +59,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "xgi" ];
 
-  meta = with lib; {
+  meta = {
     changelog = "https://github.com/xgi-org/xgi/blob/main/CHANGELOG.md#${
       builtins.replaceStrings [ "." ] [ "" ] version
     }";
     description = "Software for higher-order networks";
     homepage = "https://xgi.readthedocs.io/";
-    license = with licenses; [ bsd3 ];
+    license = with lib.licenses; [ bsd3 ];
   };
 }
