From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/66] python311Packages.pillow: add patch for CVE-2024-28219
Date: Sat, 27 Apr 2024 08:53:01 +0000
Message-ID: <307168.patch.de6944d8540b@nixpkgs.nixlore.dev>
In-Reply-To: <307168@nixpkgs.nixlore.dev>
References: <307168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307168/commits/de6944d8540b2863e104a906836746881508e193
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reintroduce mechanism from a3713143cc79e038634780745a2edb598f51fe0a
(release-20.09 branch) to fetch required binary files for
patches
---
 .../python-modules/pillow/default.nix         | 30 +++++++++++++++++++
 .../python-modules/pillow/generic.nix         |  3 +-
 2 files changed, 32 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pillow/default.nix b/pkgs/development/python-modules/pillow/default.nix
index 968b36b737b1..2ec3e5fd0460 100644
--- a/pkgs/development/python-modules/pillow/default.nix
+++ b/pkgs/development/python-modules/pillow/default.nix
@@ -2,7 +2,9 @@
 , stdenv
 , buildPythonPackage
 , pythonOlder
+, fetchpatch
 , fetchPypi
+, fetchurl
 , isPyPy
 , defusedxml, olefile, freetype, libjpeg, zlib, libtiff, libwebp, libxcrypt, tcl, lcms2, tk, libX11
 , libxcb, openjpeg, libimagequant, pyroma, numpy, pytestCheckHook, setuptools
@@ -23,6 +25,34 @@ import ./generic.nix (rec {
     hash = "sha256-6H8LLHgVfhLXaGsn1jwHD9ZdmU6N2ubzKODc9KDNAH4=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2024-28219.patch";
+      url = "https://github.com/python-pillow/Pillow/commit/2a93aba5cfcf6e241ab4f9392c13e3b74032c061.patch";
+      hash = "sha256-djbVjbWWAAr+QMErT+lFhj2HF7uGn8oI68tC+i1PHys=";
+    })
+  ];
+
+  # patching mechanism doesn't work with binary files, but the commits contain
+  # example images needed for the accompanying tests, so invent our own mechanism
+  # to put these in place
+  extraPostPatch = lib.concatMapStrings ({commit, hash, path}: let
+      src = fetchurl {
+        inherit hash;
+        url = "https://github.com/python-pillow/Pillow/raw/${commit}/${path}";
+      };
+      dest = path;
+    in ''
+      cp ${src} ${dest}
+    ''
+  ) [
+    { # needed by CVE-2024-28219.patch
+      commit = "2a93aba5cfcf6e241ab4f9392c13e3b74032c061";
+      hash = "sha256-rCgFueB7b6O6dAaqSOhNhwQQl9pmIgzCo4Xhe7KJPME=";
+      path = "Tests/icc/sGrey-v2-nano.icc";
+    }
+  ];
+
   passthru.tests = {
     inherit imageio matplotlib pilkit pydicom reportlab;
   };
diff --git a/pkgs/development/python-modules/pillow/generic.nix b/pkgs/development/python-modules/pillow/generic.nix
index 5186e8a476bb..54d3037fe700 100644
--- a/pkgs/development/python-modules/pillow/generic.nix
+++ b/pkgs/development/python-modules/pillow/generic.nix
@@ -3,6 +3,7 @@
 , disabled
 , src
 , patches ? []
+, extraPostPatch ? ""
 , meta
 , passthru ? {}
 , ...
@@ -17,7 +18,7 @@ buildPythonPackage rec {
   # https://github.com/python-pillow/Pillow/issues/1259
   postPatch = ''
     rm Tests/test_imagefont.py
-  '';
+  '' + extraPostPatch;
 
   disabledTests = [
     # Code quality mismathch 9 vs 10
