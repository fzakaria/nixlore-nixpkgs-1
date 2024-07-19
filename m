From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pycxx: 7.1.4 -> 7.1.8
Date: Fri, 19 Jul 2024 13:49:32 +0000
Message-ID: <328439.patch.ff726ee2f5a1@nixpkgs.nixlore.dev>
In-Reply-To: <328439@nixpkgs.nixlore.dev>
References: <328439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328439/commits/ff726ee2f5a1f2807f42af023fdbb5114a3ff3dc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycxx/default.nix            | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pycxx/default.nix b/pkgs/development/python-modules/pycxx/default.nix
index a99dd7445f2c..a85a556c0bc7 100644
--- a/pkgs/development/python-modules/pycxx/default.nix
+++ b/pkgs/development/python-modules/pycxx/default.nix
@@ -2,17 +2,18 @@
   lib,
   buildPythonPackage,
   fetchurl,
+  setuptools,
   python,
 }:
 
 buildPythonPackage rec {
   pname = "pycxx";
-  version = "7.1.4";
-  format = "setuptools";
+  version = "7.1.8";
+  pyproject = true;
 
   src = fetchurl {
     url = "mirror://sourceforge/cxx/CXX/PyCXX%20V${version}/pycxx-${version}.tar.gz";
-    sha256 = "MUMU+/qsm92WENYFxfjQsSuR8/nE/asYG8HgIbaAaz0=";
+    hash = "sha256-S5Hh4RQcI/vVA532NcS7bnVjIWhUj1a4POF3GTwMmMY=";
   };
 
   outputs = [
@@ -20,6 +21,8 @@ buildPythonPackage rec {
     "dev"
   ];
 
+  build-system = [ setuptools ];
+
   postInstall = ''
     mkdir -p $dev/include
     mv $out/include/${python.libPrefix}*/CXX/ $dev/include/CXX/
@@ -27,10 +30,10 @@ buildPythonPackage rec {
     sed -i "s|Src|$dev/src|" $dev/src/cxxextensions.c $dev/src/cxxsupport.cxx
   '';
 
-  meta = with lib; {
-    description = "set of classes to help create extensions of Python in the C++ language";
+  meta = {
+    description = "Set of classes to help create extensions of Python in the C++ language";
     homepage = "https://sourceforge.net/projects/cxx/";
-    maintainers = with maintainers; [ freezeboy ];
-    platforms = platforms.all;
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ freezeboy ];
   };
 }
