From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] python312Packages.pyqt6: 6.8.0 -> 6.9.0 (?)
Date: Thu, 03 Apr 2025 21:36:06 +0000
Message-ID: <395862.patch.8f29c5ebda88@nixpkgs.nixlore.dev>
In-Reply-To: <395862@nixpkgs.nixlore.dev>
References: <395862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395862/commits/8f29c5ebda887457a5bf15fbeb5b735cf4133255
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqt/6.x.nix  | 20 +++++++++----------
 .../python-modules/pyqt/pyqt6-qt-6.8.2.patch  | 12 -----------
 2 files changed, 10 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyqt/pyqt6-qt-6.8.2.patch

diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
index ad7ee1e1ff61..39151a7ff25a 100644
--- a/pkgs/development/python-modules/pyqt/6.x.nix
+++ b/pkgs/development/python-modules/pyqt/6.x.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
-  fetchPypi,
+  fetchzip,
   pkg-config,
   dbus,
   lndir,
@@ -24,15 +24,19 @@
 
 buildPythonPackage rec {
   pname = "pyqt6";
-  version = "6.8.0";
+  version = "6.9.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
 
-  src = fetchPypi {
-    pname = "PyQt6";
-    inherit version;
-    hash = "sha256-bYYo3kwqBQ8LdEYuTJy5f4Ob9v+rvKkXEXIv+ygVcNk=";
+  # It looks like a stable release, but is it? Who knows.
+  # It's not on PyPI proper yet, at least, and the current
+  # actually-released version does not build with Qt 6.9,
+  # so we kinda have to use it.
+  # "ffs smdh fam" - K900
+  src = fetchzip {
+    url = "https://web.archive.org/web/20250406083944/https://www.riverbankcomputing.com/pypi/packages/PyQt6/pyqt6-6.9.0.tar.gz";
+    hash = "sha256-UZSbz6MqdNtl2r4N8uvgNjQ+28KCzNFb5yFqPcooT5E=";
   };
 
   patches = [
@@ -41,10 +45,6 @@ buildPythonPackage rec {
     ./pyqt6-fix-dbus-mainloop-support.patch
     # confirm license when installing via pyqt6_sip
     ./pyqt5-confirm-license.patch
-    # Fix build with Qt 6.8.2
-    # See: https://gitlab.archlinux.org/archlinux/packaging/packages/pyqt6/-/blob/main/qt-6.8.2.patch
-    # FIXME: remove when merged upstream
-    ./pyqt6-qt-6.8.2.patch
   ];
 
   build-system = [
diff --git a/pkgs/development/python-modules/pyqt/pyqt6-qt-6.8.2.patch b/pkgs/development/python-modules/pyqt/pyqt6-qt-6.8.2.patch
deleted file mode 100644
index b148722434a7..000000000000
--- a/pkgs/development/python-modules/pyqt/pyqt6-qt-6.8.2.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff -ru PyQt6-6.8.0.orig/sip/QtCore/qstringconverter_base.sip PyQt6-6.8.0/sip/QtCore/qstringconverter_base.sip
---- PyQt6-6.8.0.orig/sip/QtCore/qstringconverter_base.sip       2025-01-31 12:23:09.006305233 +0100
-+++ PyQt6-6.8.0/sip/QtCore/qstringconverter_base.sip    2025-01-31 12:28:34.695224379 +0100
-@@ -22,7 +22,7 @@
- 
- %If (Qt_6_4_0 -)
- 
--class QStringConverterBase
-+class QStringConverterBase /NoDefaultCtors/
- {
- %TypeHeaderCode
- #include <qstringconverter_base.h>
