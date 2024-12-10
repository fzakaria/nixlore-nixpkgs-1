From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] treewide: rename python3Packages.debian -> python3Packages.python-debian
Date: Tue, 10 Dec 2024 17:46:28 +0000
Message-ID: <363994.patch.f5e50b74a0d7@nixpkgs.nixlore.dev>
In-Reply-To: <363994@nixpkgs.nixlore.dev>
References: <363994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363994/commits/f5e50b74a0d797dec009c9f41a712b11f1b55c04
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microsoft-edge/update.py      |  2 +-
 pkgs/by-name/sn/snapcraft/package.nix         |  2 +-
 .../python-modules/craft-archives/default.nix |  2 ++
 .../python-modules/debian/default.nix         | 35 -------------------
 .../python-modules/python-debian/default.nix  | 35 +++++++++++++++++++
 .../python-modules/reuse/default.nix          |  4 +--
 pkgs/development/tools/click/default.nix      |  4 +--
 pkgs/tools/misc/diffoscope/default.nix        |  2 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +--
 10 files changed, 47 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/development/python-modules/debian/default.nix
 create mode 100644 pkgs/development/python-modules/python-debian/default.nix

diff --git a/pkgs/by-name/mi/microsoft-edge/update.py b/pkgs/by-name/mi/microsoft-edge/update.py
index c9a048d504c8..e0d007c12f17 100755
--- a/pkgs/by-name/mi/microsoft-edge/update.py
+++ b/pkgs/by-name/mi/microsoft-edge/update.py
@@ -1,5 +1,5 @@
 #! /usr/bin/env nix-shell
-#! nix-shell -i python3 -p python3Packages.packaging python3Packages.debian common-updater-scripts
+#! nix-shell -i python3 -p python3Packages.packaging python3Packages.python-debian common-updater-scripts
 
 import base64
 import textwrap
diff --git a/pkgs/by-name/sn/snapcraft/package.nix b/pkgs/by-name/sn/snapcraft/package.nix
index 93469dd546ef..963dcdb21e64 100644
--- a/pkgs/by-name/sn/snapcraft/package.nix
+++ b/pkgs/by-name/sn/snapcraft/package.nix
@@ -82,7 +82,7 @@ python3Packages.buildPythonApplication rec {
     craft-platforms
     craft-providers
     craft-store
-    debian
+    python-debian
     docutils
     jsonschema
     launchpadlib
diff --git a/pkgs/development/python-modules/craft-archives/default.nix b/pkgs/development/python-modules/craft-archives/default.nix
index f401b5fb5294..c0d72355263d 100644
--- a/pkgs/development/python-modules/craft-archives/default.nix
+++ b/pkgs/development/python-modules/craft-archives/default.nix
@@ -8,6 +8,7 @@
   overrides,
   pydantic,
   setuptools,
+  python-debian,
   setuptools-scm,
   tabulate,
   pytest-check,
@@ -44,6 +45,7 @@ buildPythonPackage rec {
     overrides
     pydantic
     tabulate
+    python-debian
   ];
 
   pythonImportsCheck = [ "craft_archives" ];
diff --git a/pkgs/development/python-modules/debian/default.nix b/pkgs/development/python-modules/debian/default.nix
deleted file mode 100644
index f20370b86498..000000000000
--- a/pkgs/development/python-modules/debian/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  pythonOlder,
-  fetchPypi,
-  chardet,
-}:
-
-buildPythonPackage rec {
-  pname = "python-debian";
-  version = "0.1.49";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.5";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-jPZ3ow28tL56mVNsF+ETCKgnpNIgKNxZpn9sbdPw9Yw=";
-  };
-
-  propagatedBuildInputs = [ chardet ];
-
-  # No tests in archive
-  doCheck = false;
-
-  pythonImportsCheck = [ "debian" ];
-
-  meta = with lib; {
-    description = "Debian package related modules";
-    homepage = "https://salsa.debian.org/python-debian-team/python-debian";
-    changelog = "https://salsa.debian.org/python-debian-team/python-debian/-/blob/master/debian/changelog";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ nickcao ];
-  };
-}
diff --git a/pkgs/development/python-modules/python-debian/default.nix b/pkgs/development/python-modules/python-debian/default.nix
new file mode 100644
index 000000000000..f20370b86498
--- /dev/null
+++ b/pkgs/development/python-modules/python-debian/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchPypi,
+  chardet,
+}:
+
+buildPythonPackage rec {
+  pname = "python-debian";
+  version = "0.1.49";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-jPZ3ow28tL56mVNsF+ETCKgnpNIgKNxZpn9sbdPw9Yw=";
+  };
+
+  propagatedBuildInputs = [ chardet ];
+
+  # No tests in archive
+  doCheck = false;
+
+  pythonImportsCheck = [ "debian" ];
+
+  meta = with lib; {
+    description = "Debian package related modules";
+    homepage = "https://salsa.debian.org/python-debian-team/python-debian";
+    changelog = "https://salsa.debian.org/python-debian-team/python-debian/-/blob/master/debian/changelog";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ nickcao ];
+  };
+}
diff --git a/pkgs/development/python-modules/reuse/default.nix b/pkgs/development/python-modules/reuse/default.nix
index 19ce6386b45e..2048406fd23f 100644
--- a/pkgs/development/python-modules/reuse/default.nix
+++ b/pkgs/development/python-modules/reuse/default.nix
@@ -14,7 +14,7 @@
   binaryornot,
   boolean-py,
   click,
-  debian,
+  python-debian,
   jinja2,
   license-expression,
   tomlkit,
@@ -56,7 +56,7 @@ buildPythonPackage rec {
     binaryornot
     boolean-py
     click
-    debian
+    python-debian
     jinja2
     license-expression
     tomlkit
diff --git a/pkgs/development/tools/click/default.nix b/pkgs/development/tools/click/default.nix
index b703b2a4eb63..97950147254c 100644
--- a/pkgs/development/tools/click/default.nix
+++ b/pkgs/development/tools/click/default.nix
@@ -3,7 +3,7 @@
   fetchFromGitLab,
   buildPythonApplication,
   autoreconfHook,
-  debian,
+  python-debian,
   perl,
   vala,
   pkg-config,
@@ -78,7 +78,7 @@ buildPythonApplication {
   ];
 
   propagatedBuildInputs = [
-    debian
+    python-debian
     pygobject3
     setuptools
   ];
diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
index b71bf958f32b..e7ff78a8a542 100644
--- a/pkgs/tools/misc/diffoscope/default.nix
+++ b/pkgs/tools/misc/diffoscope/default.nix
@@ -190,7 +190,7 @@ python.pkgs.buildPythonApplication rec {
     ]
     ++ (with python.pkgs; [
       argcomplete
-      debian
+      python-debian
       defusedxml
       jsbeautifier
       jsondiff
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 7c18c3d69dd2..5d188743792e 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -136,6 +136,7 @@ mapAliases ({
   d2to1 = throw "d2to1 is archived and no longer works with setuptools v68"; # added 2023-07-30
   dask-xgboost = throw "dask-xgboost was removed because its features are available in xgboost"; # added 2022-05-24
   dateutil = python-dateutil; # added 2021-07-03
+  debian = python-debian; # added 2024-12-10
   deep_merge = throw "deep_merge has been removed, since it is no longer maintained and may be broken."; # added 2023-10-09
   demjson = throw "demjson has been removed, it was using setuptools 2to3 translation feature, which has been removed in setuptools 58"; # added 2022-01-18
   descartes = throw "descartes has been removed, since it is abandoned and broken"; # added 2023-06-21
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 635c2d2ac947..e8b241bfcd40 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3058,8 +3058,6 @@ self: super: with self; {
 
   deap = callPackage ../development/python-modules/deap { };
 
-  debian = callPackage ../development/python-modules/debian { };
-
   debianbts = callPackage ../development/python-modules/debianbts { };
 
   debian-inspector = callPackage ../development/python-modules/debian-inspector { };
@@ -9362,6 +9360,8 @@ self: super: with self; {
 
   python-bugzilla = callPackage ../development/python-modules/python-bugzilla { };
 
+  python-debian = callPackage ../development/python-modules/python-debian { };
+
   python-hcl2 = callPackage ../development/python-modules/python-hcl2 { };
 
   python-lorem = callPackage ../development/python-modules/python-lorem { };
