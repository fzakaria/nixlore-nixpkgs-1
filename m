From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] python313Packages.compreffor: 0.5.5 -> 0.5.6
Date: Fri, 08 Nov 2024 22:49:47 +0000
Message-ID: <354627.patch.56224891d28b@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627/commits/56224891d28b0122c6b82ad74af4df20e3594ae6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/compreffor/default.nix     | 35 +++++++++----------
 1 file changed, 17 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/compreffor/default.nix b/pkgs/development/python-modules/compreffor/default.nix
index 76cd8caa1a9a..5cf9169bb1a3 100644
--- a/pkgs/development/python-modules/compreffor/default.nix
+++ b/pkgs/development/python-modules/compreffor/default.nix
@@ -2,49 +2,48 @@
   lib,
   buildPythonPackage,
   cython,
-  fetchpatch,
   fetchPypi,
   setuptools-scm,
   fonttools,
   pytestCheckHook,
-  wheel,
 }:
 
 buildPythonPackage rec {
   pname = "compreffor";
-  version = "0.5.5";
-  format = "pyproject";
+  version = "0.5.6";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-9NMmIJC8Q4hRC/H2S7OrgoWSQ9SRIPHxHvZpPrPCvHo=";
+    hash = "sha256-icE9GDf5SD/gmqZrGe30SQ7ghColye3VIytSXaI/EA4=";
   };
 
-  patches = [
-    # https://github.com/googlefonts/compreffor/pull/153
-    (fetchpatch {
-      name = "remove-setuptools-git-ls-files.patch";
-      url = "https://github.com/googlefonts/compreffor/commit/10f563564390568febb3ed1d0f293371cbd86953.patch";
-      hash = "sha256-wNQMJFJXTFILGzAgzUXzz/rnK67/RU+exYP6MhEQAkA=";
-    })
-  ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"setuptools_git_ls_files",' ""
+    substituteInPlace setup.py \
+      --replace-fail ', "setuptools_git_ls_files"' ""
+  '';
 
-  nativeBuildInputs = [
+  build-system = [
     cython
     setuptools-scm
-    wheel
   ];
 
-  propagatedBuildInputs = [ fonttools ];
+  dependencies = [ fonttools ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  # Tests cannot seem to open the cpython module.
-  doCheck = false;
+  preCheck = ''
+    # import from $out
+    mv src/python/compreffor/test .
+    rm -r src tools
+  '';
 
   pythonImportsCheck = [ "compreffor" ];
 
   meta = with lib; {
+    changelog = "https://github.com/googlefonts/compreffor/releases/tag/${version}";
     description = "CFF table subroutinizer for FontTools";
     mainProgram = "compreffor";
     homepage = "https://github.com/googlefonts/compreffor";
