From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] python312Packages.waitress-django: avoid `lib.fileset`
Date: Tue, 31 Dec 2024 15:06:24 +0000
Message-ID: <369694.patch.bc419f5949c4@nixpkgs.nixlore.dev>
In-Reply-To: <369694@nixpkgs.nixlore.dev>
References: <369694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369694/commits/bc419f5949c49e1779da9ffecb201e42fc819b71
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/waitress-django/default.nix       | 12 +-----------
 .../python-modules/waitress-django/setup.py          | 12 ------------
 .../python-modules/waitress-django/src/setup.py      | 11 +++++++++++
 3 files changed, 12 insertions(+), 23 deletions(-)
 delete mode 100644 pkgs/development/python-modules/waitress-django/setup.py
 create mode 100644 pkgs/development/python-modules/waitress-django/src/setup.py

diff --git a/pkgs/development/python-modules/waitress-django/default.nix b/pkgs/development/python-modules/waitress-django/default.nix
index 9358f20e1a33..cb0c46abb611 100644
--- a/pkgs/development/python-modules/waitress-django/default.nix
+++ b/pkgs/development/python-modules/waitress-django/default.nix
@@ -6,22 +6,12 @@
   waitress,
 }:
 
-let
-  fs = lib.fileset;
-in
-
 buildPythonPackage {
   pname = "waitress-django";
   version = "1.0.0";
   pyproject = true;
 
-  src = fs.toSource {
-    root = ./.;
-    fileset = fs.unions [
-      ./setup.py
-      ./src
-    ];
-  };
+  src = ./src;
 
   build-system = [ setuptools ];
 
diff --git a/pkgs/development/python-modules/waitress-django/setup.py b/pkgs/development/python-modules/waitress-django/setup.py
deleted file mode 100644
index 16fde78f42a9..000000000000
--- a/pkgs/development/python-modules/waitress-django/setup.py
+++ /dev/null
@@ -1,12 +0,0 @@
-#!/usr/bin/env python
-
-from distutils.core import setup
-
-setup( name         = "waitress-django"
-     , version      = "1.0.0"
-     , description  = "A waitress WSGI server serving django"
-     , author       = "Bas van Dijk"
-     , author_email = "v.dijk.bas@gmail.com"
-     , package_dir  = {"" : "src"}
-     , scripts      = ["src/waitress-serve-django"]
-     )
diff --git a/pkgs/development/python-modules/waitress-django/src/setup.py b/pkgs/development/python-modules/waitress-django/src/setup.py
new file mode 100644
index 000000000000..65f51237b589
--- /dev/null
+++ b/pkgs/development/python-modules/waitress-django/src/setup.py
@@ -0,0 +1,11 @@
+#!/usr/bin/env python
+
+from distutils.core import setup
+
+setup( name         = "waitress-django"
+     , version      = "1.0.0"
+     , description  = "A waitress WSGI server serving django"
+     , author       = "Bas van Dijk"
+     , author_email = "v.dijk.bas@gmail.com"
+     , scripts      = ["waitress-serve-django"]
+     )
