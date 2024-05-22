From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.waitress-django: clean source
Date: Wed, 22 May 2024 10:02:05 +0000
Message-ID: <313628.patch.691216eca3d0@nixpkgs.nixlore.dev>
In-Reply-To: <313628@nixpkgs.nixlore.dev>
References: <313628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313628/commits/691216eca3d0ce5ad6ac10562e75910fa02415b0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and use PEP517 build system.
---
 .../waitress-django/default.nix               | 25 ++++++++++++++++---
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/waitress-django/default.nix b/pkgs/development/python-modules/waitress-django/default.nix
index fad82f4952ce..3384d2cd4848 100644
--- a/pkgs/development/python-modules/waitress-django/default.nix
+++ b/pkgs/development/python-modules/waitress-django/default.nix
@@ -1,12 +1,29 @@
-{ lib, buildPythonPackage, django, waitress }:
+{ lib, buildPythonPackage, setuptools, django, waitress }:
+
+let
+  fs = lib.fileset;
+in
 
 buildPythonPackage {
   pname = "waitress-django";
   version = "1.0.0";
-  format = "setuptools";
+  pyproject = true;
+
+  src = fs.toSource {
+    root = ./.;
+    fileset = fs.unions [
+      ./setup.py
+      ./src
+    ];
+  };
+
+  build-system = [ setuptools ];
+
+  pythonPath = [
+    django
+    waitress
+  ];
 
-  src = ./.;
-  pythonPath = [ django waitress ];
   doCheck = false;
 
   meta = with lib; {
