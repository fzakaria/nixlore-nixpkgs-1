From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] python312Packages.textnets: 0.9.4 -> 0.9.5
Date: Sun, 05 Jan 2025 12:39:22 +0000
Message-ID: <371116.patch.f4772fdac6d6@nixpkgs.nixlore.dev>
In-Reply-To: <371116@nixpkgs.nixlore.dev>
References: <371116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371116/commits/f4772fdac6d67ed1a13752df02f8206407b0c6ad
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jboynyc/textnets/compare/refs/tags/v0.9.4...v0.9.5

Changelog: https://github.com/jboynyc/textnets/blob/v0.9.5/HISTORY.rst
---
 .../python-modules/textnets/default.nix       | 28 +++++++++++--------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/textnets/default.nix b/pkgs/development/python-modules/textnets/default.nix
index 09b47a1b1207..00b1ea7b6244 100644
--- a/pkgs/development/python-modules/textnets/default.nix
+++ b/pkgs/development/python-modules/textnets/default.nix
@@ -3,18 +3,19 @@
   buildPythonPackage,
   cairocffi,
   cython,
-  fetchPypi,
+  en_core_web_sm,
+  fetchFromGitHub,
   igraph,
   leidenalg,
   pandas,
   poetry-core,
+  pyarrow,
   pytestCheckHook,
   pythonOlder,
   scipy,
   setuptools,
-  spacy,
   spacy-lookups-data,
-  en_core_web_sm,
+  spacy,
   toolz,
   tqdm,
   wasabi,
@@ -22,17 +23,19 @@
 
 buildPythonPackage rec {
   pname = "textnets";
-  version = "0.9.4";
-  format = "pyproject";
+  version = "0.9.5";
+  pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-4154ytzo1QpwhKA1BkVMss9fNIkysnClW/yfSVlX33M=";
+  src = fetchFromGitHub {
+    owner = "jboynyc";
+    repo = "textnets";
+    tag = "v${version}";
+    hash = "sha256-MdKPxIshSx6U2EFGDTUS4EhoByyuVf0HKqvm9cS2KNY=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     cython
     poetry-core
     setuptools
@@ -41,13 +44,16 @@ buildPythonPackage rec {
   pythonRelaxDeps = [
     "igraph"
     "leidenalg"
+    "pyarrow"
+    "toolz"
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     cairocffi
     igraph
     leidenalg
     pandas
+    pyarrow
     scipy
     spacy
     spacy-lookups-data
