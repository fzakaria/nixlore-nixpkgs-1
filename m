From: =?utf-8?q?Joosep_J=C3=A4=C3=A4ger?= <joosep.jaager@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pyqt5: add withXmlPatterns
Date: Mon, 25 Mar 2024 22:46:41 +0000
Message-ID: <299038.patch.7f69cd2c98f2@nixpkgs.nixlore.dev>
In-Reply-To: <299038@nixpkgs.nixlore.dev>
References: <299038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299038/commits/7f69cd2c98f2a31d393c121ecc9877a8febba187
X-GitHub-Login: Soupstraw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqt/5.x.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
index 0af19e2c174e..7ef0171856f5 100644
--- a/pkgs/development/python-modules/pyqt/5.x.nix
+++ b/pkgs/development/python-modules/pyqt/5.x.nix
@@ -20,6 +20,7 @@
 , withLocation ? false
 , withSerialPort ? false
 , withTools ? false
+, withXmlPatterns ? false
 , pkgsBuildTarget
 , buildPackages
 , dbusSupport ? !stdenv.isDarwin
@@ -138,6 +139,7 @@ buildPythonPackage rec {
     ++ lib.optional withLocation qtlocation
     ++ lib.optional withSerialPort qtserialport
     ++ lib.optional withTools qttools
+    ++ lib.optional withXmlPatterns qtxmlpatterns
   );
 
   buildInputs = with libsForQt5; [
@@ -155,6 +157,7 @@ buildPythonPackage rec {
     ++ lib.optional withLocation qtlocation
     ++ lib.optional withSerialPort qtserialport
     ++ lib.optional withTools qttools
+    ++ lib.optional withXmlPatterns qtxmlpatterns
   ;
 
   propagatedBuildInputs = [
@@ -171,6 +174,7 @@ buildPythonPackage rec {
     locationEnabled = withLocation;
     serialPortEnabled = withSerialPort;
     toolsEnabled = withTools;
+    xmlPatternsEnabled = withXmlPatterns;
   };
 
   dontConfigure = true;
@@ -192,6 +196,7 @@ buildPythonPackage rec {
     ++ lib.optional withLocation "PyQt5.QtPositioning"
     ++ lib.optional withSerialPort "PyQt5.QtSerialPort"
     ++ lib.optional withTools "PyQt5.QtDesigner"
+    ++ lib.optional withXmlPatterns "PyQt5.QtXmlPatterns"
   ;
 
   meta = with lib; {
