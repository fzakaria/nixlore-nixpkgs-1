From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python311Packages.pymupdf: 1.23.26 -> 1.24.0
Date: Mon, 25 Mar 2024 01:01:53 +0000
Message-ID: <298783.patch.4a3db5a7999a@nixpkgs.nixlore.dev>
In-Reply-To: <298783@nixpkgs.nixlore.dev>
References: <298783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298783/commits/4a3db5a7999aff6fb1dfcd9c33a5cfb64dd8770e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pymupdf/PyMuPDF/compare/refs/tags/1.23.26...1.24.0

Changelog: https://github.com/pymupdf/PyMuPDF/releases/tag/1.24.0
---
 .../python-modules/pymupdf/default.nix        | 25 ++++++++-----------
 1 file changed, 10 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/pymupdf/default.nix b/pkgs/development/python-modules/pymupdf/default.nix
index bf40f44732d3..641644b7c660 100644
--- a/pkgs/development/python-modules/pymupdf/default.nix
+++ b/pkgs/development/python-modules/pymupdf/default.nix
@@ -11,7 +11,7 @@
 , setuptools
 , swig
 
-# native dependencies
+# dependencies
 , freetype
 , harfbuzz
 , openjpeg
@@ -19,9 +19,7 @@
 , libjpeg_turbo
 , gumbo
 , memstreamHook
-
-# dependencies
-, mupdf
+, mupdf-headless
 
 # tests
 , fonttools
@@ -30,27 +28,27 @@
 
 let
   # PyMuPDF needs the C++ bindings generated
-  mupdf-cxx = mupdf.override { enableOcr = true; enableCxx = true; enablePython = true; python3 = python; };
+  mupdf-cxx = mupdf-headless.override { enableOcr = true; enableCxx = true; enablePython = true; python3 = python; };
 in buildPythonPackage rec {
   pname = "pymupdf";
-  version = "1.23.26";
+  version = "1.24.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "pymupdf";
     repo = "PyMuPDF";
     rev = "refs/tags/${version}";
-    hash = "sha256-m2zq04+PDnlzFuqeSt27UhdHXTHxpHdMPIg5RQl/5bQ=";
+    hash = "sha256-lTyYVKKbrIUNrU7N+JOjjMslsXARSTdjdPNsuHI0tiw=";
   };
 
   # swig is not wrapped as python package
   # libclang calls itself just clang in wheel metadata
   postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace '"swig",' "" \
-      --replace "libclang" "clang"
+    substituteInPlace setup.py \
+      --replace-fail "ret.append( 'swig')" "pass" \
+      --replace-fail "'libclang'" "'clang'"
   '';
 
   nativeBuildInputs = [
@@ -67,14 +65,11 @@ in buildPythonPackage rec {
     jbig2dec
     libjpeg_turbo
     gumbo
+    mupdf-cxx
   ] ++ lib.optionals (stdenv.system == "x86_64-darwin") [
     memstreamHook
   ];
 
-  propagatedBuildInputs = [
-    mupdf-cxx
-  ];
-
   env = {
     # force using system MuPDF (must be defined in environment and empty)
     PYMUPDF_SETUP_MUPDF_BUILD = "";
