From: "Vinicius Provenzano" <vinicius@provenzano.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/21] Fixes pointed by github checker
Date: Sun, 15 Oct 2023 13:38:24 +0000
Message-ID: <261218.patch.64318d905bff@nixpkgs.nixlore.dev>
In-Reply-To: <261218@nixpkgs.nixlore.dev>
References: <261218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261218/commits/64318d905bff9c46301916c8ed1ec1d68496a3fb
X-GitHub-Login: nodupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                     | 13 ++++++-------
 pkgs/by-name/co/comictagger/package.nix             |  6 ------
 pkgs/development/python-modules/py7zr/default.nix   |  3 +--
 .../python-modules/unrar-cffi/default.nix           |  8 ++------
 pkgs/top-level/python-packages.nix                  |  6 +++---
 5 files changed, 12 insertions(+), 24 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c919005d81f5..468920706966 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14194,6 +14194,12 @@
     githubId = 4633847;
     name = "Ben Hamlin";
   };
+  provenzano = {
+    name = "Vinicius Provenzano";
+    email = "viniciusxp@gmail.com";
+    github = "nodupe";
+    githubID = "8133687";
+  };
   prrlvr = {
     email = "po@prrlvr.fr";
     github = "prrlvr";
@@ -18408,13 +18414,6 @@
     github = "vinetos";
     githubId = 10145351;
   };
-  provenzano = {
-    name = "Vinicius Provenzano";
-    email = "viniciusxp@gmail.com";
-    github = "nodupe";
-    githubID = "8133687";
-  };
-
   vinnymeller = {
     email = "vinnymeller@proton.me";
     github = "vinnymeller";
diff --git a/pkgs/by-name/co/comictagger/package.nix b/pkgs/by-name/co/comictagger/package.nix
index 1c7f25f8e65f..b91b02bc6d16 100644
--- a/pkgs/by-name/co/comictagger/package.nix
+++ b/pkgs/by-name/co/comictagger/package.nix
@@ -7,7 +7,6 @@
 , rar
 , qt5
 , python3Packages
-
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -52,18 +51,13 @@ python3.pkgs.buildPythonApplication rec {
     python3.pkgs.xcffib
 
   ];
-
   nativeBuildInputs = [ git
     qt5.wrapQtAppsHook
                       ];
-
-  
   buildInputs = [
     qt5.qtbase
     qt5.qtwayland
-
   ];
-
   meta = with lib; {
     description = "A multi-platform app for writing metadata to digital comics";
     homepage = "https://github.com/comictagger/comictagger";
diff --git a/pkgs/development/python-modules/py7zr/default.nix b/pkgs/development/python-modules/py7zr/default.nix
index ffa74ee3af74..8db4103a3d29 100644
--- a/pkgs/development/python-modules/py7zr/default.nix
+++ b/pkgs/development/python-modules/py7zr/default.nix
@@ -14,8 +14,7 @@
 , texttable
 , poetry-core
 , setuptools
-  ,setuptools-scm
-   
+,setuptools-scm
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/unrar-cffi/default.nix b/pkgs/development/python-modules/unrar-cffi/default.nix
index ff65e9c4b731..e49d6837024f 100644
--- a/pkgs/development/python-modules/unrar-cffi/default.nix
+++ b/pkgs/development/python-modules/unrar-cffi/default.nix
@@ -5,26 +5,22 @@
 , setuptools
 , setuptools-scm
 , pytest-runner
-
 }:
 
 buildPythonPackage rec {
   pname = "unrar-cffi";
   version = "0.2.2";
-  format = "pyproject"; 
-
+  format = "pyproject";
   src = fetchPypi {
     inherit pname version;
     sha256 = "sha256-nebZB8ByhyS+B6z8tHnq3yaS8QOcp88t8mirtd+vS10=";
   };
-
   propagatedBuildInputs = [
     cffi
     setuptools
     setuptools-scm
     pytest-runner
-  ];  
-
+  ];
   meta = with lib; {
     description = "Read RAR file from python -- cffi edition";
     homepage = "https://github.com/davide-romanini/unrar-cffi";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 91485d978a52..3bc84ee2c467 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9063,7 +9063,7 @@ self: super: with self; {
   py65 = callPackage ../development/python-modules/py65 { };
 
   py7zr = callPackage ../development/python-modules/py7zr { };
-  
+
   pyaehw4a1 = callPackage ../development/python-modules/pyaehw4a1 { };
 
   pyatag = callPackage ../development/python-modules/pyatag { };
@@ -9109,7 +9109,7 @@ self: super: with self; {
   pyinstaller = callPackage ../development/python-modules/pyinstaller {};
 
   pyinstaller-hooks-contrib = callPackage ../development/python-modules/pyinstaller-hooks-contrib {};
-  
+
   pyinstaller-versionfile = callPackage ../development/python-modules/pyinstaller-versionfile { };
 
   pyisy = callPackage ../development/python-modules/pyisy { };
@@ -15120,7 +15120,7 @@ self: super: with self; {
   unpaddedbase64 = callPackage ../development/python-modules/unpaddedbase64 { };
 
   unrar-cffi = callPackage ../development/python-modules/unrar-cffi { };
-  
+
   unrardll = callPackage ../development/python-modules/unrardll { };
 
   unrpa = callPackage ../development/python-modules/unrpa { };
