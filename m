From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/26] pyppmd: init at 1.1.0
Date: Sat, 14 Dec 2024 05:03:36 +0000
Message-ID: <365111.patch.4744b9eac503@nixpkgs.nixlore.dev>
In-Reply-To: <365111@nixpkgs.nixlore.dev>
References: <365111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365111/commits/4744b9eac5030b95cc316061cf80d8469aa7ddf4
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyppmd/default.nix         | 20 +++++++++----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/pyppmd/default.nix b/pkgs/development/python-modules/pyppmd/default.nix
index e802173140d5..a6e96f53f5d9 100644
--- a/pkgs/development/python-modules/pyppmd/default.nix
+++ b/pkgs/development/python-modules/pyppmd/default.nix
@@ -1,36 +1,34 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-
-, setuptools
-, setuptools-scm
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  setuptools,
+  setuptools-scm,
 }:
 
-buildPythonPackage rec{
+buildPythonPackage rec {
   pname = "pyppmd";
   version = "1.1.0";
 
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-HTjOLkt+uEtTvIpSOAuU9mumw5MouIALMMK1vzFpOXM=";
   };
 
-
   build-system = [
     setuptools
     setuptools-scm
   ];
 
-
   pythonImportsCheck = [ "pyppmd" ];
 
   meta = with lib; {
     homepage = "https://codeberg.org/miurahr/pyppmd";
     description = "PPMd compression/decompression library";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ ByteSudoer ];
+    maintainers = with maintainers; [ PopeRigby ];
   };
 
 }
