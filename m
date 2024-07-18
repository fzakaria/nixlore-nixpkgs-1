From: "Jess Kay" <jesskay@psquid.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.brother-ql: switch to maintained fork
Date: Thu, 18 Jul 2024 22:16:13 +0000
Message-ID: <328273.patch.af48f8f0c697@nixpkgs.nixlore.dev>
In-Reply-To: <328273@nixpkgs.nixlore.dev>
References: <328273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328273/commits/af48f8f0c69779b8074147cc7cf304c22901188b
X-GitHub-Login: jesskay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switches upstream to https://github.com/LunarEclipse363/brother_ql_next, and make the appropriate changes to version, format, and dependencies to follow upstream's changes.

This fork incorporates the pillow patch that was previously required, so it has been removed.
---
 .../python-modules/brother-ql/default.nix     | 24 +++++++------------
 1 file changed, 9 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/brother-ql/default.nix b/pkgs/development/python-modules/brother-ql/default.nix
index ccf512a05db2..045ca469daf2 100644
--- a/pkgs/development/python-modules/brother-ql/default.nix
+++ b/pkgs/development/python-modules/brother-ql/default.nix
@@ -1,7 +1,7 @@
 {
   fetchPypi,
-  fetchpatch,
   buildPythonPackage,
+  setuptools,
   future,
   packbits,
   pillow,
@@ -10,36 +10,30 @@
   mock,
   click,
   attrs,
+  jsons,
   lib,
 }:
 
 buildPythonPackage rec {
   pname = "brother-ql";
-  version = "0.9.4";
-  format = "setuptools";
+  version = "0.11.1";
+  format = "pyproject";
 
   src = fetchPypi {
-    pname = "brother_ql";
+    pname = "brother_ql_next";
     inherit version;
-    hash = "sha256-H1xXoDnwEsnCBDl/RwAB9267dINCHr3phdDLPGFOhmA=";
+    hash = "sha256-jG8OvzDy2+2OpdVVixNguLsSwRbSIyvVEbVvorcgxfU=";
   };
 
   propagatedBuildInputs = [
+    setuptools
     future
     packbits
     pillow
     pyusb
     click
     attrs
-  ];
-
-  patches = [
-    (fetchpatch {
-      # Make compatible with Pillow>=10.0; https://github.com/pklaus/brother_ql/pull/143
-      name = "brother-ql-pillow10-compat.patch";
-      url = "https://github.com/pklaus/brother_ql/commit/a7e1b94b41f3a6e0f8b365598bc34fb47ca95a6d.patch";
-      hash = "sha256-v3YhmsUWBwE/Vli1SbTQO8q1zbtWYI9iMlVFvz5sxmg=";
-    })
+    jsons
   ];
 
   meta = with lib; {
@@ -48,7 +42,7 @@ buildPythonPackage rec {
       Python package for the raster language protocol of the Brother QL series label printers
       (QL-500, QL-550, QL-570, QL-700, QL-710W, QL-720NW, QL-800, QL-820NWB, QL-1050 and more)
     '';
-    homepage = "https://github.com/pklaus/brother_ql";
+    homepage = "https://github.com/LunarEclipse363/brother_ql_next";
     license = licenses.gpl3;
     maintainers = with maintainers; [ grahamc ];
     mainProgram = "brother_ql";
