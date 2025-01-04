From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pdfposter: drop dependency on pypdf2
Date: Sat, 04 Jan 2025 00:06:06 +0000
Message-ID: <370757.patch.c8263e67a5ff@nixpkgs.nixlore.dev>
In-Reply-To: <370757@nixpkgs.nixlore.dev>
References: <370757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370757/commits/c8263e67a5ff75c819b9775c7edc63a4f4d5f4c7
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We adopt the (not yet released) upstream patch to use pypdf (the
successor pf pypdf2).

Includes a bit of refactoring of the derivation.
---
 pkgs/by-name/pd/pdfposter/package.nix         | 50 +++++------
 ...rt-to-python-library-pypdf-version-3.patch | 84 +++++++++++++++++++
 2 files changed, 110 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/by-name/pd/pdfposter/port-to-python-library-pypdf-version-3.patch

diff --git a/pkgs/by-name/pd/pdfposter/package.nix b/pkgs/by-name/pd/pdfposter/package.nix
index e241327cf2de..fad90bd53af0 100644
--- a/pkgs/by-name/pd/pdfposter/package.nix
+++ b/pkgs/by-name/pd/pdfposter/package.nix
@@ -1,35 +1,37 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchPypi,
+  fetchFromGitHub,
 }:
-let
-  localPython = python3.override {
-    self = localPython;
-    packageOverrides = self: super: {
-      # Can be removed once this is merged
-      # https://gitlab.com/pdftools/pdfposter/-/merge_requests/7
-      pypdf2 = super.pypdf2.overridePythonAttrs (oldAttrs: rec {
-        version = "2.11.1";
-        format = "setuptools";
-        pyproject = null;
-        src = fetchPypi {
-          pname = "PyPDF2";
-          inherit version;
-          hash = "sha256-PHut1RLCFxHrF4nC6tv5YnkonA+URS7lSoZHO/vv1zI=";
-        };
-      });
-    };
-  };
-in
-with localPython.pkgs;
-buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "pdfposter";
   version = "0.8.1";
-  format = "setuptools";
+  pyproject = true;
+
+  dependencies = with python3Packages; [
+    (pypdf.overridePythonAttrs {
+      version = "4.3.1";
+
+      src = fetchFromGitHub {
+        owner = "py-pdf";
+        repo = "pypdf";
+        rev = "refs/tags/${version}";
+        # fetch sample files used in tests
+        fetchSubmodules = true;
+        hash = "sha256-wSF20I5WaxRoN0n0jxB5O3mAAIOxP/TclYBTRAUwYHo=";
+      };
+    })
+  ];
 
-  propagatedBuildInputs = [ pypdf2 ];
+  build-system = with python3Packages; [
+    setuptools
+  ];
 
+  patches = [
+    # based on https://gitlab.com/pdftools/pdfposter/-/commit/066aeb918db7504f21ee9127b35603a06101a72a.patch
+    ./port-to-python-library-pypdf-version-3.patch
+  ];
   src = fetchPypi {
     pname = "pdftools.pdfposter";
     inherit version;
diff --git a/pkgs/by-name/pd/pdfposter/port-to-python-library-pypdf-version-3.patch b/pkgs/by-name/pd/pdfposter/port-to-python-library-pypdf-version-3.patch
new file mode 100644
index 000000000000..dcced94044fb
--- /dev/null
+++ b/pkgs/by-name/pd/pdfposter/port-to-python-library-pypdf-version-3.patch
@@ -0,0 +1,84 @@
+Patch based on upstream commit 066aeb918db7504f21ee9127b35603a06101a72a
+
+The PyPdf2 package changed a lot and was renamed to just `pypdf`.
+---
+
+diff --git a/docs/Installation.rst b/docs/Installation.rst
+index ec55082..ab18154 100644
+--- a/docs/Installation.rst
++++ b/docs/Installation.rst
+@@ -51,11 +51,11 @@ If this is not provided, please refer to the
+ `pip homepage <https://pip.pypa.io/en/stable/installing/>`_ for help.
+ 
+ 
+-Optionally you might want to install `PyPDF2`
++Optionally you might want to install `pypdf`
+ - which is a requirement for |pdfposter| -
+ provided by your distribution or vendor
+ so at least this package will be maintained by your distribution.
+-Check for a package named ``python-pypdf2`` or that like.
++Check for a package named ``python3-pypdf`` or that like.
+ 
+ Then continue with :ref:`installing pdfposter` below.
+ 
+@@ -65,7 +65,7 @@ Then continue with :ref:`installing pdfposter` below.
+ Installing |pdfposter| using :command:`pip`
+ ---------------------------------------------
+ 
+-After installing `Python` (and optionally `PyPDF2`), just run::
++After installing `Python` (and optionally `pypdf`), just run::
+ 
+   sudo pip install pdfposter
+ 
+diff --git a/pdftools/pdfposter/__init__.py b/pdftools/pdfposter/__init__.py
+index 838795e..6b4a36d 100644
+--- a/pdftools/pdfposter/__init__.py
++++ b/pdftools/pdfposter/__init__.py
+@@ -24,9 +24,9 @@ __copyright__ = "Copyright 2008-2022 by Hartmut Goebel <h.goebel@crazy-compilers
+ __license__ = "SPDX-License-Identifier: GPL-3.0-or-later"
+ __version__ = "0.8.1"
+ 
+-from PyPDF2 import PdfWriter, PdfReader, PageObject
+-from PyPDF2.types import NameObject
+-from PyPDF2.generic import ContentStream, RectangleObject, IndirectObject
++from pypdf import PdfWriter, PdfReader, PageObject
++from pypdf.types import NameObject
++from pypdf.generic import ContentStream, RectangleObject, IndirectObject
+ 
+ import logging
+ from logging import log
+diff --git a/pdftools/pdfposter/cmd.py b/pdftools/pdfposter/cmd.py
+index 51d87aa..9a20357 100644
+--- a/pdftools/pdfposter/cmd.py
++++ b/pdftools/pdfposter/cmd.py
+@@ -27,7 +27,7 @@ __license__ = "SPDX-License-Identifier: GPL-3.0-or-later"
+ from . import main, __version__, DEFAULT_MEDIASIZE, papersizes, DecryptionError
+ from .i18n import _
+ import re
+-import PyPDF2.errors
++import pypdf.errors
+ import argparse
+ 
+ # pattern for parsing user textual box spec
+@@ -192,7 +192,7 @@ try:
+         main(args, infilename=args.infilename, outfilename=args.outfilename)
+     except DecryptionError as e:
+         raise SystemExit(str(e))
+-    except PyPDF2.errors.PdfReadError as e:
++    except pypdf.errors.PdfReadError as e:
+         parser.error('The input-file is either currupt or no PDF at all: %s'
+                      % e)
+ 
+diff --git a/setup.cfg b/setup.cfg
+index 9616800..1e2f2d6 100644
+--- a/setup.cfg
++++ b/setup.cfg
+@@ -41,7 +41,7 @@ namespace_packages = pdftools
+ include_package_data = True
+ zip_safe = True
+ install_requires = 
+-	PyPDF2 >= 2.1.1, < 3
++ pypdf >= 3.0, < 5 
+ 
+ [options.entry_points]
+ console_scripts = 
