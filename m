From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.jedi-language-server: modernise
Date: Sun, 10 Nov 2024 21:25:35 +0000
Message-ID: <355072.patch.d3c201838e2e@nixpkgs.nixlore.dev>
In-Reply-To: <355072@nixpkgs.nixlore.dev>
References: <355072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355072/commits/d3c201838e2ee8755aa5a6d5b7e5af6241018348
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Don't use `with lib;` in `meta`.
- Use modern dependencies arguments to `buildPythonPackage`.
- Don't use `repo = pname` in `src`.
- Use "pyproject = true;" instead of "format = pyproject".
- Reorder inputs to the order they are used, and put them in sections.
---
 .../jedi-language-server/default.nix          | 34 ++++++++++++-------
 1 file changed, 21 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/jedi-language-server/default.nix b/pkgs/development/python-modules/jedi-language-server/default.nix
index c4574b6ea00e..f08a92c9113a 100644
--- a/pkgs/development/python-modules/jedi-language-server/default.nix
+++ b/pkgs/development/python-modules/jedi-language-server/default.nix
@@ -1,37 +1,45 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
-  docstring-to-markdown,
   fetchFromGitHub,
+  pythonOlder,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  docstring-to-markdown,
   jedi,
   lsprotocol,
-  poetry-core,
-  pygls,
   pydantic,
-  pyhamcrest,
+  pygls,
+
+  # tests
   pytestCheckHook,
+  pyhamcrest,
   python-lsp-jsonrpc,
-  pythonOlder,
-  stdenv,
 }:
 
 buildPythonPackage rec {
   pname = "jedi-language-server";
   version = "0.42.0";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "pappasam";
-    repo = pname;
+    repo = "jedi-language-server";
     rev = "refs/tags/v${version}";
     hash = "sha256-KWkKIKiaRR26CctDFrHJAITM+nmRKGxLeC5HHwVZz4s=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [
+    poetry-core
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     docstring-to-markdown
     jedi
     lsprotocol
@@ -57,12 +65,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "jedi_language_server" ];
 
-  meta = with lib; {
+  meta = {
     description = "Language Server for the latest version(s) of Jedi";
     mainProgram = "jedi-language-server";
     homepage = "https://github.com/pappasam/jedi-language-server";
     changelog = "https://github.com/pappasam/jedi-language-server/blob/${version}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ doronbehar ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ doronbehar ];
   };
 }
