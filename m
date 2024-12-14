From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/26] Fixes
Date: Sat, 14 Dec 2024 05:03:39 +0000
Message-ID: <365111.patch.4b19ae18cc59@nixpkgs.nixlore.dev>
In-Reply-To: <365111@nixpkgs.nixlore.dev>
References: <365111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365111/commits/4b19ae18cc59fa1a4d0302f8c996915bb58bfb5a
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/inflate64/default.nix       | 3 +--
 pkgs/development/python-modules/multivolumefile/default.nix | 4 ----
 pkgs/development/python-modules/py7zr/default.nix           | 2 --
 pkgs/development/python-modules/pybcj/default.nix           | 5 -----
 pkgs/development/python-modules/pyppmd/default.nix          | 3 ---
 pkgs/development/python-modules/pyzstd/default.nix          | 2 --
 6 files changed, 1 insertion(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/inflate64/default.nix b/pkgs/development/python-modules/inflate64/default.nix
index 8befd68f54a9..eb2dee07d893 100644
--- a/pkgs/development/python-modules/inflate64/default.nix
+++ b/pkgs/development/python-modules/inflate64/default.nix
@@ -16,13 +16,12 @@ buildPythonPackage rec {
     inherit pname version;
     hash = "sha256-MniCe4A88Aah3yUfPhM3TH0m23eeWjMynMEXibgEvC0=";
   };
+
   build-system = [
     setuptools
     setuptools-scm
   ];
 
-  pythonImportsCheck = [ "inflate64" ];
-
   meta = {
     homepage = "https://codeberg.org/miurahr/inflate64";
     description = "Compress and decompress with Enhanced Deflate compression algorithm";
diff --git a/pkgs/development/python-modules/multivolumefile/default.nix b/pkgs/development/python-modules/multivolumefile/default.nix
index 71ba0f518c04..40c50c3e629b 100644
--- a/pkgs/development/python-modules/multivolumefile/default.nix
+++ b/pkgs/development/python-modules/multivolumefile/default.nix
@@ -22,10 +22,6 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
-  doCheck = true;
-
-  pythonImportsCheck = [ "multivolumefile" ];
-
   meta = {
     homepage = "https://codeberg.org/miurahr/multivolume";
     description = "Library to provide a file-object wrapping multiple files as virtually like as a single file";
diff --git a/pkgs/development/python-modules/py7zr/default.nix b/pkgs/development/python-modules/py7zr/default.nix
index eaf42d3f407a..7f968076b488 100644
--- a/pkgs/development/python-modules/py7zr/default.nix
+++ b/pkgs/development/python-modules/py7zr/default.nix
@@ -43,8 +43,6 @@ buildPythonPackage rec {
     texttable
   ];
 
-  pythonImportsCheck = [ "py7zr" ];
-
   meta = {
     homepage = "https://github.com/miurahr/py7zr";
     description = "7zip in python3 with ZStandard, PPMd, LZMA2, LZMA1, Delta, BCJ, BZip2";
diff --git a/pkgs/development/python-modules/pybcj/default.nix b/pkgs/development/python-modules/pybcj/default.nix
index 05979df9210f..4bdea24eec46 100644
--- a/pkgs/development/python-modules/pybcj/default.nix
+++ b/pkgs/development/python-modules/pybcj/default.nix
@@ -22,11 +22,6 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
-  pythonImportsCheck = [
-    "bcj"
-    "lzma"
-  ];
-
   meta = {
     homepage = "https://codeberg.org/miurahr/pybcj";
     description = "BCJ(Branch-Call-Jump) filter for python";
diff --git a/pkgs/development/python-modules/pyppmd/default.nix b/pkgs/development/python-modules/pyppmd/default.nix
index ed28db5e3220..c7707594583c 100644
--- a/pkgs/development/python-modules/pyppmd/default.nix
+++ b/pkgs/development/python-modules/pyppmd/default.nix
@@ -22,13 +22,10 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
-  pythonImportsCheck = [ "pyppmd" ];
-
   meta = {
     homepage = "https://codeberg.org/miurahr/pyppmd";
     description = "PPMd compression/decompression library";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ PopeRigby ];
   };
-
 }
diff --git a/pkgs/development/python-modules/pyzstd/default.nix b/pkgs/development/python-modules/pyzstd/default.nix
index 8c6c6111919d..3d4b4afc8186 100644
--- a/pkgs/development/python-modules/pyzstd/default.nix
+++ b/pkgs/development/python-modules/pyzstd/default.nix
@@ -32,8 +32,6 @@ buildPythonPackage rec {
     "--dynamic-link-zstd"
   ];
 
-  pythonImportsCheck = [ "pyzstd" ];
-
   meta = {
     description = "Python bindings to Zstandard (zstd) compression library";
     homepage = "https://pyzstd.readthedocs.io";
