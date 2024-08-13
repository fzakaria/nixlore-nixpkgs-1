From: "Abhishek Adhikari" <abhiayush23@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pymssql: format
Date: Tue, 13 Aug 2024 07:37:04 +0000
Message-ID: <334326.patch.892daf95d5db@nixpkgs.nixlore.dev>
In-Reply-To: <334326@nixpkgs.nixlore.dev>
References: <334326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334326/commits/892daf95d5dbde24bbed61b216a8205a7d830059
X-GitHub-Login: sith-lord-vader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymssql/default.nix        | 37 ++++---------------
 1 file changed, 8 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/python-modules/pymssql/default.nix b/pkgs/development/python-modules/pymssql/default.nix
index e0c93c40a744..4dc8a292664d 100644
--- a/pkgs/development/python-modules/pymssql/default.nix
+++ b/pkgs/development/python-modules/pymssql/default.nix
@@ -1,15 +1,5 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  freetds,
-  krb5,
-  openssl,
-  cython,
-  setuptools-scm,
-  sqlparse,
-  tomli
-}:
+{ lib, buildPythonPackage, fetchPypi, freetds, krb5, openssl, cython
+, setuptools-scm, sqlparse, tomli }:
 
 buildPythonPackage rec {
   pname = "pymssql";
@@ -21,28 +11,17 @@ buildPythonPackage rec {
     hash = "sha256-8DTka1aAYdFxSPHe3qZI+dX2tzQOjP/g7bqhcTy0q6s=";
   };
 
-  build-system = [
-    setuptools-scm
-    tomli
-    cython
-  ];
+  build-system = [ setuptools-scm tomli cython ];
 
-  buildInputs = [
-    krb5
-    openssl
-    freetds
-  ];
+  buildInputs = [ krb5 openssl freetds ];
 
-  propagatedBuildInputs = [
-    sqlparse
-  ];
+  propagatedBuildInputs = [ sqlparse ];
 
-  pythonImportsCheck = [
-    "pymssql"
-  ];
+  pythonImportsCheck = [ "pymssql" ];
 
   meta = with lib; {
-    description = "A simple database interface for Python that builds on top of FreeTDS to provide a Python DB-API (PEP-249) interface to Microsoft SQL Server.";
+    description =
+      "A simple database interface for Python that builds on top of FreeTDS to provide a Python DB-API (PEP-249) interface to Microsoft SQL Server.";
     homepage = "https://github.com/pymssql/pymssql";
     license = licenses.lgpl21;
     maintainers = [ maintainers.sith-lord-vader ];
