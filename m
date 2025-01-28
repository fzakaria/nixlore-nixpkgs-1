From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.weasyprint: 62.3 -> 63.0
Date: Tue, 28 Jan 2025 23:53:43 +0000
Message-ID: <377642.patch.c6b1915a7805@nixpkgs.nixlore.dev>
In-Reply-To: <377642@nixpkgs.nixlore.dev>
References: <377642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377642/commits/c6b1915a7805f9d3fbba87d4c57bab35857ff61a
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/weasyprint/default.nix     | 20 +++++++++------
 .../weasyprint/library-paths.patch            | 25 +++++++++++--------
 2 files changed, 28 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
index bc6c57e94083..dad6d224b0f2 100644
--- a/pkgs/development/python-modules/weasyprint/default.nix
+++ b/pkgs/development/python-modules/weasyprint/default.nix
@@ -20,19 +20,20 @@
   pythonOlder,
   substituteAll,
   tinycss2,
+  tinyhtml5,
 }:
 
 buildPythonPackage rec {
   pname = "weasyprint";
-  version = "62.3";
-  format = "pyproject";
+  version = "63.0";
+  pyproject = true;
 
   disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit version;
     pname = "weasyprint";
-    hash = "sha256-jYaA1zL3+g/LxYdpKlpcsJXDUlYnBmkY1uIDy/Qrf80=";
+    hash = "sha256-7CTGT9zGPkFossJOuJse6KcRKBp9f9s+7T9UmVSJydE=";
   };
 
   patches = [
@@ -44,12 +45,13 @@ buildPythonPackage rec {
       pango = "${pango.out}/lib/libpango-1.0${stdenv.hostPlatform.extensions.sharedLibrary}";
       pangocairo = "${pango.out}/lib/libpangocairo-1.0${stdenv.hostPlatform.extensions.sharedLibrary}";
       harfbuzz = "${harfbuzz.out}/lib/libharfbuzz${stdenv.hostPlatform.extensions.sharedLibrary}";
+      harfbuzz_subset = "${harfbuzz.out}/lib/libharfbuzz-subset${stdenv.hostPlatform.extensions.sharedLibrary}";
     })
   ];
 
-  nativeBuildInputs = [ flit-core ];
+  build-system = [ flit-core ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     cffi
     cssselect2
     fonttools
@@ -58,6 +60,7 @@ buildPythonPackage rec {
     pydyf
     pyphen
     tinycss2
+    tinyhtml5
   ] ++ fonttools.optional-dependencies.woff;
 
   nativeCheckInputs = [
@@ -75,6 +78,11 @@ buildPythonPackage rec {
     "test_linear_gradients_12"
   ];
 
+  pythonRelaxDeps = [
+    "pyphen"
+  ];
+  pythonImportsCheck = [ "weasyprint" ];
+
   FONTCONFIG_FILE = "${fontconfig.out}/etc/fonts/fonts.conf";
 
   # Set env variable explicitly for Darwin, but allow overriding when invoking directly
@@ -90,8 +98,6 @@ buildPythonPackage rec {
     export HOME=$TMPDIR
   '';
 
-  pythonImportsCheck = [ "weasyprint" ];
-
   meta = with lib; {
     description = "Converts web documents to PDF";
     mainProgram = "weasyprint";
diff --git a/pkgs/development/python-modules/weasyprint/library-paths.patch b/pkgs/development/python-modules/weasyprint/library-paths.patch
index e54561a4018a..6495ecc48af2 100644
--- a/pkgs/development/python-modules/weasyprint/library-paths.patch
+++ b/pkgs/development/python-modules/weasyprint/library-paths.patch
@@ -1,32 +1,37 @@
 diff --git a/weasyprint/text/ffi.py b/weasyprint/text/ffi.py
-index 3aba3e75..dde0e260 100644
+index 3accacf3..57cee0df 100644
 --- a/weasyprint/text/ffi.py
 +++ b/weasyprint/text/ffi.py
-@@ -429,22 +429,11 @@ if hasattr(os, 'add_dll_directory'):  # pragma: no cover
+@@ -441,25 +441,12 @@ if hasattr(os, 'add_dll_directory'):  # pragma: no cover
          with suppress((OSError, FileNotFoundError)):
              os.add_dll_directory(dll_directory)
  
 -gobject = _dlopen(
--    ffi, 'gobject-2.0-0', 'gobject-2.0', 'libgobject-2.0-0',
+-    ffi, 'libgobject-2.0-0', 'gobject-2.0-0', 'gobject-2.0',
 -    'libgobject-2.0.so.0', 'libgobject-2.0.dylib', 'libgobject-2.0-0.dll')
 -pango = _dlopen(
--    ffi, 'pango-1.0-0', 'pango-1.0', 'libpango-1.0-0', 'libpango-1.0.so.0',
+-    ffi, 'libpango-1.0-0', 'pango-1.0-0', 'pango-1.0', 'libpango-1.0.so.0',
 -    'libpango-1.0.dylib', 'libpango-1.0-0.dll')
 -harfbuzz = _dlopen(
--    ffi, 'harfbuzz', 'harfbuzz-0.0', 'libharfbuzz-0',
--    'libharfbuzz.so.0', 'libharfbuzz.so.0', 'libharfbuzz.0.dylib',
--    'libharfbuzz-0.dll')
+-    ffi, 'libharfbuzz-0', 'harfbuzz', 'harfbuzz-0.0',
+-    'libharfbuzz.so.0', 'libharfbuzz.0.dylib', 'libharfbuzz-0.dll')
+-harfbuzz_subset = _dlopen(
+-    ffi, 'libharfbuzz-subset-0', 'harfbuzz-subset', 'harfbuzz-subset-0.0',
+-    'libharfbuzz-subset.so.0', 'libharfbuzz-subset.0.dylib', 'libharfbuzz-subset-0.dll',
+-    allow_fail=True)
 -fontconfig = _dlopen(
--    ffi, 'fontconfig-1', 'fontconfig', 'libfontconfig', 'libfontconfig.so.1',
--    'libfontconfig.1.dylib', 'libfontconfig-1.dll')
+-    ffi, 'libfontconfig-1', 'fontconfig-1', 'fontconfig',
+-    'libfontconfig.so.1', 'libfontconfig.1.dylib', 'libfontconfig-1.dll')
 -pangoft2 = _dlopen(
--    ffi, 'pangoft2-1.0-0', 'pangoft2-1.0', 'libpangoft2-1.0-0',
+-    ffi, 'libpangoft2-1.0-0', 'pangoft2-1.0-0', 'pangoft2-1.0',
 -    'libpangoft2-1.0.so.0', 'libpangoft2-1.0.dylib', 'libpangoft2-1.0-0.dll')
 +gobject = _dlopen(ffi, '@gobject@')
 +pango = _dlopen(ffi, '@pango@')
 +harfbuzz = _dlopen(ffi, '@harfbuzz@')
++harfbuzz_subset = _dlopen(ffi, '@harfbuzz_subset@')
 +fontconfig = _dlopen(ffi, '@fontconfig@')
 +pangoft2 = _dlopen(ffi, '@pangoft2@')
  
  gobject.g_type_init()
  
+
