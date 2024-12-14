From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/26] pybcj: init at 1.0.2
Date: Sat, 14 Dec 2024 05:03:35 +0000
Message-ID: <365111.patch.5fb530a96c91@nixpkgs.nixlore.dev>
In-Reply-To: <365111@nixpkgs.nixlore.dev>
References: <365111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365111/commits/5fb530a96c919e7165ab15807bbb8b293c21265e
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pybcj/default.nix          | 25 ++++++++++---------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pybcj/default.nix b/pkgs/development/python-modules/pybcj/default.nix
index c28c02847e81..c27f9df6a2e4 100644
--- a/pkgs/development/python-modules/pybcj/default.nix
+++ b/pkgs/development/python-modules/pybcj/default.nix
@@ -1,35 +1,36 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, setuptools
-, setuptools-scm
-
-, pytest
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  setuptools,
+  setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "pybcj";
   version = "1.0.2";
-  format = "pyproject";
+
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-x/W+9/R3I8U0ION3vGTSVThDvui8rF8K0HarFSR4ABg=";
   };
 
-
   build-system = [
     setuptools
     setuptools-scm
   ];
 
-
-  pythonImportsCheck = [ "bcj" "lzma" ];
+  pythonImportsCheck = [
+    "bcj"
+    "lzma"
+  ];
 
   meta = with lib; {
     homepage = "https://codeberg.org/miurahr/pybcj";
     description = "BCJ(Branch-Call-Jump) filter for python";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ ByteSudoer ];
+    maintainers = with maintainers; [ PopeRigby ];
   };
 }
