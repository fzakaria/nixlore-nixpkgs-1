From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python312Packages.jupyter: 1.0.0 -> 1.1.1
Date: Sun, 01 Sep 2024 03:02:57 +0000
Message-ID: <338730.patch.601e1bf83e25@nixpkgs.nixlore.dev>
In-Reply-To: <338730@nixpkgs.nixlore.dev>
References: <338730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338730/commits/601e1bf83e25b69c25e52e5e9140c7c7ab51c5c9
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jupyter/default.nix        | 30 +++++++++++--------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter/default.nix b/pkgs/development/python-modules/jupyter/default.nix
index 72f9238edb8b..a3c9be651059 100644
--- a/pkgs/development/python-modules/jupyter/default.nix
+++ b/pkgs/development/python-modules/jupyter/default.nix
@@ -2,41 +2,45 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  notebook,
-  qtconsole,
-  jupyter-console,
-  nbconvert,
+  setuptools,
   ipykernel,
   ipywidgets,
+  jupyter-console,
+  jupyterlab,
+  nbconvert,
+  notebook,
 }:
 
 buildPythonPackage rec {
-  version = "1.0.0";
-  format = "setuptools";
   pname = "jupyter";
+  version = "1.1.1";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "d9dc4b3318f310e34c82951ea5d6683f67bed7def4b259fafbfe4f1beb1d8e5f";
+    hash = "sha256-1VRnvOq96knX42JK9+M9WcN//1PtOjUOGslXvtcx3no=";
   };
 
-  propagatedBuildInputs = [
-    notebook
-    qtconsole
-    jupyter-console
-    nbconvert
+  build-system = [ setuptools ];
+
+  dependencies = [
     ipykernel
     ipywidgets
+    jupyter-console
+    jupyterlab
+    nbconvert
+    notebook
   ];
 
   # Meta-package, no tests
   doCheck = false;
 
+  dontUsePythonImportsCheck = true;
+
   meta = with lib; {
     description = "Installs all the Jupyter components in one go";
     homepage = "https://jupyter.org/";
     license = licenses.bsd3;
-    platforms = platforms.all;
     priority = 100; # This is a metapackage which is unimportant
   };
 }
