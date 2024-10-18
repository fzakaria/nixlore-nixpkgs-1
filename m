From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] python312Packages.glyphsets: add PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION
Date: Fri, 18 Oct 2024 19:20:44 +0000
Message-ID: <349610.patch.81ee4faf9323@nixpkgs.nixlore.dev>
In-Reply-To: <349610@nixpkgs.nixlore.dev>
References: <349610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349610/commits/81ee4faf93230e0c8cbc8af3febb08cbe70afcdf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/glyphsets/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/glyphsets/default.nix b/pkgs/development/python-modules/glyphsets/default.nix
index e918de58ae85..d9adb9dcb35f 100644
--- a/pkgs/development/python-modules/glyphsets/default.nix
+++ b/pkgs/development/python-modules/glyphsets/default.nix
@@ -1,16 +1,17 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
   defcon,
+  fetchPypi,
   fonttools,
   gflanguages,
   glyphslib,
   pytestCheckHook,
+  pythonOlder,
   pyyaml,
   requests,
-  setuptools,
   setuptools-scm,
+  setuptools,
   unicodedata2,
 }:
 
@@ -19,11 +20,15 @@ buildPythonPackage rec {
   version = "1.0.0";
   pyproject = true;
 
+  disabled = pythonOlder "3.8";
+
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-fa+W1IGIZcn1P1xNKm1Yb/TOuf4QdDVnIvlDkOLOcLY=";
   };
 
+  env.PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION = "python";
+
   postPatch = ''
     substituteInPlace setup.py \
       --replace-fail "setuptools_scm>=8.0.4,<8.1" "setuptools_scm"
@@ -57,9 +62,10 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Google Fonts glyph set metadata";
-    mainProgram = "glyphsets";
     homepage = "https://github.com/googlefonts/glyphsets";
+    changelog = "https://github.com/googlefonts/glyphsets/blob/v${version}/CHANGELOG.md";
     license = licenses.asl20;
     maintainers = with maintainers; [ danc86 ];
+    mainProgram = "glyphsets";
   };
 }
