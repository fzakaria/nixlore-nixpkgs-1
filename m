From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python312Packages.pyqt6-webengine: 6.7.0 -> 6.8.0
Date: Sun, 15 Dec 2024 14:58:39 +0000
Message-ID: <365385.patch.a34a4b5f8bae@nixpkgs.nixlore.dev>
In-Reply-To: <365385@nixpkgs.nixlore.dev>
References: <365385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365385/commits/a34a4b5f8bae9df3611fd005913184794ca36af0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f831c075dd5002c5534d7b4cc85822061fbceb05)
---
 .../pyqt6-webengine/default.nix               | 27 +++++++++++--------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/pyqt6-webengine/default.nix b/pkgs/development/python-modules/pyqt6-webengine/default.nix
index 59a2a1eeab86..be38e6c78f35 100644
--- a/pkgs/development/python-modules/pyqt6-webengine/default.nix
+++ b/pkgs/development/python-modules/pyqt6-webengine/default.nix
@@ -15,15 +15,15 @@
 
 buildPythonPackage rec {
   pname = "pyqt6-webengine";
-  version = "6.7.0";
-  format = "pyproject";
+  version = "6.8.0";
+  pyproject = true;
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     pname = "PyQt6_WebEngine";
     inherit version;
-    hash = "sha256-aO3HrbbZ4nX13pVogeecyg1x+tQ5q+qhDYI7/1rFUAE=";
+    hash = "sha256-ZARepiK2pBiCwrGPVa6XFLhmCs/walTpEOtygiwvP/I=";
   };
 
   # fix include path and increase verbosity
@@ -53,19 +53,24 @@ buildPythonPackage rec {
 
   dontWrapQtApps = true;
 
+  build-system = [
+    sip
+    pyqt-builder
+  ];
+
+  dependencies = [
+    pyqt6
+  ];
+
   nativeBuildInputs = with qt6Packages; [
     pkg-config
     lndir
-    sip
     qtwebengine
     qmake
-    pyqt-builder
   ];
 
   buildInputs = with qt6Packages; [ qtwebengine ];
 
-  propagatedBuildInputs = [ pyqt6 ];
-
   passthru = {
     inherit sip;
   };
@@ -80,12 +85,12 @@ buildPythonPackage rec {
     "PyQt6.QtWebEngineWidgets"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Python bindings for Qt6 WebEngine";
     homepage = "https://riverbankcomputing.com/";
-    license = licenses.gpl3Only;
+    license = lib.licenses.gpl3Only;
     inherit (mesa.meta) platforms;
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       LunNova
       nrdxp
     ];
