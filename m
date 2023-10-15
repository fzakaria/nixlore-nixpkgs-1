From: "Vinicius Provenzano" <vinicius@provenzano.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/21] comictagger: init at 1.5.5
Date: Sun, 15 Oct 2023 13:38:23 +0000
Message-ID: <261218.patch.404842395dc7@nixpkgs.nixlore.dev>
In-Reply-To: <261218@nixpkgs.nixlore.dev>
References: <261218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261218/commits/404842395dc7b086e593b60403b59142155d4f73
X-GitHub-Login: nodupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds comictagger, a multi-platform app for writing metadata to
digital comics, written in Python and PyQt.

The github project can be found here:
https://github.com/comictagger/comictagger

The following are python dependencies needed:
* py7zr
* pyinstaller
* pyinstaller-hooks-contrib
* settngs
* text2digits
* unrar-cffi
* wordninja

In this commit there are also those packages.

This is my first package, I expect "obvious" mistakes.

I've built and successfully run it on linux, for sure Mac dependencies
are different.

Note: To work on wayland it needs to be called from the command line
with a specific environemnt variable - I do not know how to handle it
at package level:

$ QT_QPA_PLATFORM=wayland comictagger
---
 maintainers/maintainer-list.nix               |  7 ++
 pkgs/by-name/co/comictagger/package.nix       | 73 +++++++++++++++++++
 .../python-modules/py7zr/default.nix          | 56 ++++++++++++++
 .../pyinstaller-hooks-contrib/default.nix     | 26 +++++++
 .../python-modules/pyinstaller/default.nix    | 55 ++++++++++++++
 .../python-modules/settngs/default.nix        | 31 ++++++++
 .../python-modules/text2digits/default.nix    | 26 +++++++
 .../python-modules/unrar-cffi/default.nix     | 34 +++++++++
 .../python-modules/wordninja/default.nix      | 26 +++++++
 pkgs/top-level/python-packages.nix            | 17 +++++
 10 files changed, 351 insertions(+)
 create mode 100644 pkgs/by-name/co/comictagger/package.nix
 create mode 100644 pkgs/development/python-modules/py7zr/default.nix
 create mode 100644 pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix
 create mode 100644 pkgs/development/python-modules/pyinstaller/default.nix
 create mode 100644 pkgs/development/python-modules/settngs/default.nix
 create mode 100644 pkgs/development/python-modules/text2digits/default.nix
 create mode 100644 pkgs/development/python-modules/unrar-cffi/default.nix
 create mode 100644 pkgs/development/python-modules/wordninja/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d92d24f883d9..c919005d81f5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18408,6 +18408,13 @@
     github = "vinetos";
     githubId = 10145351;
   };
+  provenzano = {
+    name = "Vinicius Provenzano";
+    email = "viniciusxp@gmail.com";
+    github = "nodupe";
+    githubID = "8133687";
+  };
+
   vinnymeller = {
     email = "vinnymeller@proton.me";
     github = "vinnymeller";
diff --git a/pkgs/by-name/co/comictagger/package.nix b/pkgs/by-name/co/comictagger/package.nix
new file mode 100644
index 000000000000..1c7f25f8e65f
--- /dev/null
+++ b/pkgs/by-name/co/comictagger/package.nix
@@ -0,0 +1,73 @@
+{ lib
+, unrar
+, python3
+, fetchgit
+, poetry
+, git
+, rar
+, qt5
+, python3Packages
+
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "comictagger";
+  version = "1.5.5";
+  format = "pyproject";
+
+  src = fetchgit {
+    url = "https://github.com/comictagger/comictagger.git";
+    rev = "refs/tags/1.5.5";
+    sha256 = "sha256-w9YwscJffXJMLCiGUVRC92S2gS1yJPFr+0ttIEW02mc=";
+    leaveDotGit = "true";
+  };
+
+  propagatedBuildInputs = [
+
+    python3.pkgs.appdirs
+    python3.pkgs.beautifulsoup4
+    python3.pkgs.importlib-metadata
+    python3.pkgs.configparser
+    python3.pkgs.natsort
+    python3.pkgs.pathvalidate
+    python3.pkgs.rarfile
+    python3.pkgs.zipfile2
+    python3.pkgs.py7zr
+    python3.pkgs.pyicu
+    python3.pkgs.pillow
+    python3.pkgs.pycountry
+    python3.pkgs.rapidfuzz
+    python3.pkgs.pyinstaller
+    python3.pkgs.pypdf2
+    python3.pkgs.pyqt5
+    python3.pkgs.pyrate-limiter
+    python3.pkgs.requests
+    python3.pkgs.settngs
+    python3.pkgs.setuptools
+    python3.pkgs.setuptools_scm
+    python3.pkgs.text2digits
+    python3.pkgs.typing-extensions
+    python3.pkgs.wordninja
+    python3.pkgs.unrar-cffi
+    python3.pkgs.xcffib
+
+  ];
+
+  nativeBuildInputs = [ git
+    qt5.wrapQtAppsHook
+                      ];
+
+  
+  buildInputs = [
+    qt5.qtbase
+    qt5.qtwayland
+
+  ];
+
+  meta = with lib; {
+    description = "A multi-platform app for writing metadata to digital comics";
+    homepage = "https://github.com/comictagger/comictagger";
+    license = licenses.asl20;
+    maintainers =  [ maintainers.provenzano ];
+  };
+}
diff --git a/pkgs/development/python-modules/py7zr/default.nix b/pkgs/development/python-modules/py7zr/default.nix
new file mode 100644
index 000000000000..ffa74ee3af74
--- /dev/null
+++ b/pkgs/development/python-modules/py7zr/default.nix
@@ -0,0 +1,56 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, brotli
+, brotlicffi
+, importlib-metadata
+#, inflate64
+#, multivolumefile
+, psutil
+#, pybcj
+, pycryptodomex
+#, pyppmd
+#, pyzstd
+, texttable
+, poetry-core
+, setuptools
+  ,setuptools-scm
+   
+}:
+
+buildPythonPackage rec {
+  pname = "py7zr";
+  version = "0.20.6";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-0Dbe4R/Oaa2NT6hgJcz8SjUR7CfuHGtb2NZ1kxPb0Hc=";
+  };
+
+  propagatedBuildInputs = [
+    brotli
+    brotlicffi
+    importlib-metadata
+ #   inflate64
+ #   multivolumefile
+    psutil
+ #   pybcj
+    pycryptodomex
+  # pyppmd
+#    pyzstd
+    texttable
+    poetry-core
+    setuptools
+    setuptools-scm
+  ];
+
+
+
+  meta = with lib; {
+    description = "Pure python 7-zip library";
+    homepage = "";
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [  ];
+  };
+}
diff --git a/pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix b/pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix
new file mode 100644
index 000000000000..976aa92d428b
--- /dev/null
+++ b/pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix
@@ -0,0 +1,26 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "pyinstaller-hooks-contrib";
+  version = "2023.9";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-dghLWYjjlXqd8WnSqTXWVQATaWfnEN3r9XJj8akJzYA=";
+  };
+
+  propagatedBuildInputs = [ ];
+
+#  pythonImportsCheck = [ "macholib" ];
+
+  meta = with lib; {
+    description = "Community maintained hooks for PyInstaller";
+    homepage = "https://github.com/pyinstaller/pyinstaller-hooks-contrib";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [  ];
+  };
+}
diff --git a/pkgs/development/python-modules/pyinstaller/default.nix b/pkgs/development/python-modules/pyinstaller/default.nix
new file mode 100644
index 000000000000..1315a5b2927a
--- /dev/null
+++ b/pkgs/development/python-modules/pyinstaller/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, altgraph
+, importlib-metadata
+, packaging
+, pefile
+, setuptools
+,zlib
+,python3Packages
+, bash
+}:
+
+buildPythonPackage rec {
+  pname = "pyinstaller";
+  version = "6.0.0";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-1wLP8EHzDnpTUAtjDgewgeUyjUZVAjMZJT1zk151reI=";
+  };
+
+  propagatedBuildInputs = [
+    altgraph
+    importlib-metadata
+    packaging
+#    python3Packages.pyinstaller-hooks-contrib
+    setuptools
+    zlib
+    packaging
+    python3Packages.pyinstaller-hooks-contrib
+    python3Packages.wheel
+  ];
+  nativeBuildInputs = [
+    altgraph
+    importlib-metadata
+    packaging
+#    python3Packages.pyinstaller-hooks-contrib
+    setuptools
+    zlib
+    packaging
+    python3Packages.pyinstaller-hooks-contrib
+    python3Packages.wheel
+  ];
+
+#  pythonImportsCheck = [ "pyinstaller" ];
+
+  meta = with lib; {
+    description = "PyInstaller bundles a Python application and all its dependencies into a single package";
+    homepage = "https://www.pyinstaller.org/";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [  ];
+  };
+}
diff --git a/pkgs/development/python-modules/settngs/default.nix b/pkgs/development/python-modules/settngs/default.nix
new file mode 100644
index 000000000000..b70d9eab6ce5
--- /dev/null
+++ b/pkgs/development/python-modules/settngs/default.nix
@@ -0,0 +1,31 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, typing-extensions
+  ,python3Packages
+}:
+
+buildPythonPackage rec {
+  pname = "settngs";
+  version = "0.7.2";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-r09vq9aFXWw0mdqHl3DYZyndrSVwR0XlhKOzy3c/xfo=";
+  };
+
+  propagatedBuildInputs = [
+    typing-extensions
+python3Packages.pytest
+  ];
+
+#  pythonImportsCheck = [ "settngs" ];
+
+  meta = with lib; {
+    description = "A library for managing settings";
+    homepage = "https://github.com/lordwelch/settngs";
+    license = licenses.mit;
+    maintainers = with maintainers; [  ];
+  };
+}
diff --git a/pkgs/development/python-modules/text2digits/default.nix b/pkgs/development/python-modules/text2digits/default.nix
new file mode 100644
index 000000000000..59922e996106
--- /dev/null
+++ b/pkgs/development/python-modules/text2digits/default.nix
@@ -0,0 +1,26 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "text2digits";
+  version = "0.1.0";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-oB2NyNVxediIulid9A4Ccw878t2JKrIsN1OOR5lyi7I=";
+  };
+
+  propagatedBuildInputs = [ ];
+
+  pythonImportsCheck = [ "text2digits" ];
+
+  meta = with lib; {
+    description = "A small library to convert text numbers to digits in a string";
+    homepage = "https://github.com/careless25/text2digits";
+    license = licenses.mit;
+    maintainers = with maintainers; [  ];
+  };
+}
diff --git a/pkgs/development/python-modules/unrar-cffi/default.nix b/pkgs/development/python-modules/unrar-cffi/default.nix
new file mode 100644
index 000000000000..ff65e9c4b731
--- /dev/null
+++ b/pkgs/development/python-modules/unrar-cffi/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, cffi
+, setuptools
+, setuptools-scm
+, pytest-runner
+
+}:
+
+buildPythonPackage rec {
+  pname = "unrar-cffi";
+  version = "0.2.2";
+  format = "pyproject"; 
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-nebZB8ByhyS+B6z8tHnq3yaS8QOcp88t8mirtd+vS10=";
+  };
+
+  propagatedBuildInputs = [
+    cffi
+    setuptools
+    setuptools-scm
+    pytest-runner
+  ];  
+
+  meta = with lib; {
+    description = "Read RAR file from python -- cffi edition";
+    homepage = "https://github.com/davide-romanini/unrar-cffi";
+    license = licenses.asl20;
+    maintainers = with maintainers; [  ];
+  };
+}
diff --git a/pkgs/development/python-modules/wordninja/default.nix b/pkgs/development/python-modules/wordninja/default.nix
new file mode 100644
index 000000000000..be208584961d
--- /dev/null
+++ b/pkgs/development/python-modules/wordninja/default.nix
@@ -0,0 +1,26 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "wordninja";
+  version = "2.0.0";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-GhzH7BRq0Z1vcZQe6CrvPTEiFwDw2L+EQTbPjfedKBo=";
+  };
+
+  propagatedBuildInputs = [ ];
+
+  pythonImportsCheck = [ "wordninja" ];
+
+  meta = with lib; {
+    description = "Probabilistically split concatenated words using NLP based on English Wikipedia uni-gram frequencies";
+    homepage = "https://github.com/keredson/wordninja";
+    license = licenses.mit;
+    maintainers = with maintainers; [  ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 06d5d17d87b8..91485d978a52 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20,6 +20,9 @@ self: super: with self; {
 
   bootstrapped-pip = toPythonModule (callPackage ../development/python-modules/bootstrapped-pip { });
 
+
+
+
   setuptools = callPackage ../development/python-modules/setuptools { };
 
   a2wsgi = callPackage ../development/python-modules/a2wsgi { };
@@ -9059,6 +9062,8 @@ self: super: with self; {
 
   py65 = callPackage ../development/python-modules/py65 { };
 
+  py7zr = callPackage ../development/python-modules/py7zr { };
+  
   pyaehw4a1 = callPackage ../development/python-modules/pyaehw4a1 { };
 
   pyatag = callPackage ../development/python-modules/pyatag { };
@@ -9101,6 +9106,10 @@ self: super: with self; {
 
   pyhumps = callPackage ../development/python-modules/pyhumps { };
 
+  pyinstaller = callPackage ../development/python-modules/pyinstaller {};
+
+  pyinstaller-hooks-contrib = callPackage ../development/python-modules/pyinstaller-hooks-contrib {};
+  
   pyinstaller-versionfile = callPackage ../development/python-modules/pyinstaller-versionfile { };
 
   pyisy = callPackage ../development/python-modules/pyisy { };
@@ -12681,6 +12690,8 @@ self: super: with self; {
 
   setuptoolsTrial = callPackage ../development/python-modules/setuptoolstrial { };
 
+  settngs = callPackage ../development/python-modules/settngs { };
+
   seventeentrack = callPackage ../development/python-modules/seventeentrack { };
 
   sexpdata = callPackage ../development/python-modules/sexpdata { };
@@ -13691,6 +13702,8 @@ self: super: with self; {
 
   testfixtures = callPackage ../development/python-modules/testfixtures { };
 
+  text2digits = callPackage ../development/python-modules/text2digits { };
+
   textfsm = callPackage ../development/python-modules/textfsm { };
 
   textile = callPackage ../development/python-modules/textile { };
@@ -15106,6 +15119,8 @@ self: super: with self; {
 
   unpaddedbase64 = callPackage ../development/python-modules/unpaddedbase64 { };
 
+  unrar-cffi = callPackage ../development/python-modules/unrar-cffi { };
+  
   unrardll = callPackage ../development/python-modules/unrardll { };
 
   unrpa = callPackage ../development/python-modules/unrpa { };
@@ -15552,6 +15567,8 @@ self: super: with self; {
 
   wordfreq = callPackage ../development/python-modules/wordfreq { };
 
+  wordninja = callPackage ../development/python-modules/wordninja { };
+
   worldengine = callPackage ../development/python-modules/worldengine { };
 
   wrapio = callPackage ../development/python-modules/wrapio { };
