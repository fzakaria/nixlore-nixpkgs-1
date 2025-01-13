From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python312Packages.pymorphy2: refactor
Date: Mon, 13 Jan 2025 06:01:34 +0000
Message-ID: <373369.patch.7b52bf4a4007@nixpkgs.nixlore.dev>
In-Reply-To: <373369@nixpkgs.nixlore.dev>
References: <373369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373369/commits/7b52bf4a400719487f1e42535e507a25b033c184
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymorphy2/default.nix      | 45 ++++++++++++++-----
 1 file changed, 34 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/pymorphy2/default.nix b/pkgs/development/python-modules/pymorphy2/default.nix
index 748f7d8d24a3..ce25a54c00cc 100644
--- a/pkgs/development/python-modules/pymorphy2/default.nix
+++ b/pkgs/development/python-modules/pymorphy2/default.nix
@@ -1,26 +1,36 @@
 {
   lib,
-  fetchPypi,
+  fetchFromGitHub,
   buildPythonPackage,
-  isPy3k,
+  setuptools,
   dawg-python,
   docopt,
   pymorphy2-dicts-ru,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "pymorphy2";
   version = "0.9.1";
-  format = "setuptools";
+  pyproject = true;
 
-  disabled = !isPy3k;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-hsRHFX3uLrI0HvvkU44SgadUdWuhqjLad6iWFMWLVgw=";
+  src = fetchFromGitHub {
+    owner = "pymorphy2";
+    repo = "pymorphy2";
+    tag = version;
+    hash = "sha256-J7mSq6TY06q06LIRYDwjiHjqXRIxRCX423KOfhK92/U=";
   };
 
-  propagatedBuildInputs = [
+  # fix for python>=3.11
+  # https://github.com/pymorphy2/pymorphy2/pull/161
+  postPatch = ''
+    substituteInPlace pymorphy2/units/base.py \
+      --replace-fail "args, varargs, kw, default = inspect.getargspec(cls.__init__)" "args = inspect.getfullargspec(cls.__init__).args"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
     dawg-python
     docopt
     pymorphy2-dicts-ru
@@ -28,11 +38,24 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pymorphy2" ];
 
-  meta = with lib; {
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTests = [
+    # AssertionError
+    "test_has_parse"
+    "test_has_parse_title"
+    "test_has_parse_upper"
+    "test_has_proper_lexemes"
+    "test_normal_forms"
+    "test_threading_multiple_morph_analyzers"
+    "test_threading_single_morph_analyzer"
+  ];
+
+  meta = {
     description = "Morphological analyzer/inflection engine for Russian and Ukrainian";
     mainProgram = "pymorphy";
     homepage = "https://github.com/kmike/pymorphy2";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     maintainers = [ ];
   };
 }
