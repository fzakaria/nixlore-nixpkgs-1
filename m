From: "Ulrik Strid" <ulrik@strid.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pyqt6: 6.7.0.dev2404081550 -> 6.7.1
Date: Tue, 15 Oct 2024 06:23:41 +0000
Message-ID: <348697.patch.63eab14928dd@nixpkgs.nixlore.dev>
In-Reply-To: <348697@nixpkgs.nixlore.dev>
References: <348697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348697/commits/63eab14928dd8661c342e3904bdd4c8c23977090
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqt/6.x.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
index 9f031347d354..408a9cc8e605 100644
--- a/pkgs/development/python-modules/pyqt/6.x.nix
+++ b/pkgs/development/python-modules/pyqt/6.x.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
-  fetchurl,
+  fetchPypi,
   pkg-config,
   dbus,
   lndir,
@@ -25,17 +25,15 @@
 
 buildPythonPackage rec {
   pname = "pyqt6";
-  version = "6.7.0.dev2404081550";
+  version = "6.7.1";
   format = "pyproject";
 
   disabled = pythonOlder "3.6";
 
-  src = fetchurl {
-    urls = [
-      "https://riverbankcomputing.com/pypi/packages/PyQt6/PyQt6-${version}.tar.gz"
-      "http://web.archive.org/web/20240411124842if_/https://riverbankcomputing.com/pypi/packages/PyQt6/PyQt6-${version}.tar.gz"
-    ];
-    hash = "sha256-H5qZ/rnruGh+UVSXLZyTSvjagmmli/iYq+7BaIzl1YQ=";
+  src = fetchPypi {
+    pname = "PyQt6";
+    inherit version;
+    hash = "sha256-NnKoLM06YumasgChOQNCHiko45n9olztmNFAMTrVnLk=";
   };
 
   patches = [
