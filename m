From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/26] multivolumefile: init at 0.2.3
Date: Sat, 14 Dec 2024 05:03:33 +0000
Message-ID: <365111.patch.d6b47d3bc6f4@nixpkgs.nixlore.dev>
In-Reply-To: <365111@nixpkgs.nixlore.dev>
References: <365111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365111/commits/d6b47d3bc6f4b913b7b10377864f3fad63fd84b1
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/multivolumefile/default.nix    | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/multivolumefile/default.nix b/pkgs/development/python-modules/multivolumefile/default.nix
index c2309aa7cef4..8b1b92ce76bb 100644
--- a/pkgs/development/python-modules/multivolumefile/default.nix
+++ b/pkgs/development/python-modules/multivolumefile/default.nix
@@ -1,15 +1,16 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, setuptools
-, setuptools-scm
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  setuptools,
+  setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "multivolumefile";
   version = "0.2.3";
 
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -29,6 +30,6 @@ buildPythonPackage rec {
     homepage = "https://codeberg.org/miurahr/multivolume";
     description = "Library to provide a file-object wrapping multiple files as virtually like as a single file";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ ByteSudoer ];
+    maintainers = with maintainers; [ PopeRigby ];
   };
 }
