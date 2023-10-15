From: "Vinicius Provenzano" <vinicius@provenzano.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/21] Removed not needed package and corrected placement of qt5.qtwayland
Date: Sun, 15 Oct 2023 13:38:31 +0000
Message-ID: <261218.patch.75d2756939a1@nixpkgs.nixlore.dev>
In-Reply-To: <261218@nixpkgs.nixlore.dev>
References: <261218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261218/commits/75d2756939a1492f45abf32364714358c02a5219
X-GitHub-Login: nodupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed typos
Moved to pyproject module settngs
Restrict the platform for x64_64-linux
---
 maintainers/maintainer-list.nix                     | 2 +-
 pkgs/by-name/co/comictagger/package.nix             | 7 ++++---
 pkgs/development/python-modules/settngs/default.nix | 9 ++++++---
 3 files changed, 11 insertions(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3ce0038f4aa2..ef5bd2216e80 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14198,7 +14198,7 @@
     name = "Vinicius Provenzano";
     email = "viniciusxp@gmail.com";
     github = "nodupe";
-    githubID = "8133687";
+    githubId = 8133687;
   };
   prrlvr = {
     email = "po@prrlvr.fr";
diff --git a/pkgs/by-name/co/comictagger/package.nix b/pkgs/by-name/co/comictagger/package.nix
index b91b02bc6d16..93988daf5043 100644
--- a/pkgs/by-name/co/comictagger/package.nix
+++ b/pkgs/by-name/co/comictagger/package.nix
@@ -43,25 +43,26 @@ python3.pkgs.buildPythonApplication rec {
     python3.pkgs.requests
     python3.pkgs.settngs
     python3.pkgs.setuptools
-    python3.pkgs.setuptools_scm
     python3.pkgs.text2digits
     python3.pkgs.typing-extensions
     python3.pkgs.wordninja
     python3.pkgs.unrar-cffi
     python3.pkgs.xcffib
-
+    qt5.qtwayland
   ];
   nativeBuildInputs = [ git
     qt5.wrapQtAppsHook
                       ];
   buildInputs = [
     qt5.qtbase
-    qt5.qtwayland
+
   ];
   meta = with lib; {
     description = "A multi-platform app for writing metadata to digital comics";
     homepage = "https://github.com/comictagger/comictagger";
     license = licenses.asl20;
     maintainers =  [ maintainers.provenzano ];
+    platforms = [ "x86_64-linux" ];
   };
+
 }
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
