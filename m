From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pymupdf: 1.25.2 -> 1.26.0
Date: Sat, 24 May 2025 14:45:42 +0000
Message-ID: <410552.patch.8e1033656ea1@nixpkgs.nixlore.dev>
In-Reply-To: <410552@nixpkgs.nixlore.dev>
References: <410552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410552/commits/8e1033656ea15c6c47ad3b3cd890be45ab8e29d5
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pymupdf/PyMuPDF/blob/1.26.0/changes.txt
---
 .../python-modules/pymupdf/default.nix        | 25 ++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/pymupdf/default.nix b/pkgs/development/python-modules/pymupdf/default.nix
index 8db2acf59a3c..0942ab73c432 100644
--- a/pkgs/development/python-modules/pymupdf/default.nix
+++ b/pkgs/development/python-modules/pymupdf/default.nix
@@ -37,35 +37,25 @@ let
     enableOcr = true;
     enableCxx = true;
     enablePython = true;
+    enableBarcode = true;
     python3 = python;
   };
 in
 buildPythonPackage rec {
   pname = "pymupdf";
-  version = "1.25.2";
+  version = "1.26.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "pymupdf";
     repo = "PyMuPDF";
     tag = version;
-    hash = "sha256-6XbHQ8PE9IF0kngUhYkFSGjwgt+r+19v+PeDAQin2Ko=";
+    hash = "sha256-juBjlS9/ykpji9RbDcyOjAu+cVSDaFc3HAmxYHTylt8=";
   };
 
-  patches = [
-    # Fix build against mupdf-1.25.3:
-    #   https://github.com/pymupdf/PyMuPDF/pull/4248
-    (fetchpatch {
-      name = "mupdf-1.25.3.patch";
-      url = "https://github.com/pymupdf/PyMuPDF/commit/f42ef85058fee087d3f5e565f34a7657aad11240.patch";
-      hash = "sha256-X5JF8nPLj4uubdEdvUJ5aEf0yZkW+ks99pzua0vCrZc=";
-    })
-  ];
-
   # swig is not wrapped as Python package
-  # libclang calls itself just clang in wheel metadata
   postPatch = ''
     substituteInPlace setup.py \
       --replace-fail "ret.append( 'swig')" "pass" \
@@ -125,6 +115,13 @@ buildPythonPackage rec {
     "test_color_count"
     "test_3050"
     "test_textbox3"
+    "test_3493"
+    "test_4180"
+    # Requires downloads
+    "test_4457"
+    "test_4445"
+    # Not a git repository, so git ls-files fails
+    "test_open2"
   ];
 
   pythonImportsCheck = [
