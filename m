From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/26] py7zr: init at 0.22.0
Date: Sat, 14 Dec 2024 05:03:34 +0000
Message-ID: <365111.patch.f775a3d30f7c@nixpkgs.nixlore.dev>
In-Reply-To: <365111@nixpkgs.nixlore.dev>
References: <365111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365111/commits/f775a3d30f7c9eb4a2e7500db98c93a33f3f3a96
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/py7zr/default.nix          | 41 +++++++++----------
 1 file changed, 19 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/py7zr/default.nix b/pkgs/development/python-modules/py7zr/default.nix
index 2ac681cd03b4..5fc064af7529 100644
--- a/pkgs/development/python-modules/py7zr/default.nix
+++ b/pkgs/development/python-modules/py7zr/default.nix
@@ -1,31 +1,28 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-
-, setuptools
-, setuptools-scm
-
-
-, brotli
-, inflate64
-, multivolumefile
-, psutil
-, pybcj
-, pycryptodomex
-, pyppmd
-, pyzstd
-, texttable
-
+{
+  brotli,
+  buildPythonPackage,
+  fetchPypi,
+  inflate64,
+  lib,
+  multivolumefile,
+  psutil,
+  pybcj,
+  pycryptodomex,
+  pyppmd,
+  pyzstd,
+  setuptools,
+  setuptools-scm,
+  texttable,
 }:
 buildPythonPackage rec {
   pname = "py7zr";
-  version = "0.21.1";
+  version = "0.22.0";
 
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-3t6O2LezKzWGrEdto6SCtp3UMyKUIL8PYsSVQEtyx5k=";
+    hash = "sha256-xseupZE1NRhAA7c5OEkPmk2EGFmOUz+cqZHTuORaE54=";
   };
 
   build-system = [
@@ -51,6 +48,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/miurahr/py7zr";
     description = "7zip in python3 with ZStandard, PPMd, LZMA2, LZMA1, Delta, BCJ, BZip2";
     license = licenses.gpl2Only;
-    maintainers = with maintainers; [ ByteSudoer ];
+    maintainers = with maintainers; [ PopeRigby ];
   };
 }
