From: "Vinicius Provenzano" <vinicius@provenzano.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/21] Moved to pyproject module settngs
Date: Sun, 15 Oct 2023 13:38:29 +0000
Message-ID: <261218.patch.f64ce5c17b54@nixpkgs.nixlore.dev>
In-Reply-To: <261218@nixpkgs.nixlore.dev>
References: <261218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261218/commits/f64ce5c17b5407a7c169c7b65bbdc9fdc8dd2c73
X-GitHub-Login: nodupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/settngs/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/settngs/default.nix b/pkgs/development/python-modules/settngs/default.nix
index b70d9eab6ce5..508187a2963e 100644
--- a/pkgs/development/python-modules/settngs/default.nix
+++ b/pkgs/development/python-modules/settngs/default.nix
@@ -2,13 +2,15 @@
 , buildPythonPackage
 , fetchPypi
 , typing-extensions
-  ,python3Packages
+, python3Packages
+, setuptools-scm
+
 }:
 
 buildPythonPackage rec {
   pname = "settngs";
   version = "0.7.2";
-  format = "setuptools";
+  format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
@@ -17,7 +19,8 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     typing-extensions
-python3Packages.pytest
+    python3Packages.pytest
+    setuptools-scm
   ];
 
 #  pythonImportsCheck = [ "settngs" ];
