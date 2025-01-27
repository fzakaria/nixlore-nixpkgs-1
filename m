From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] python312Packages.markdown2: 2.4.10 -> 2.5.2
Date: Mon, 27 Jan 2025 09:03:37 +0000
Message-ID: <377253.patch.384543ff8712@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/384543ff871276bbe2f5d042dc2a3d0645637d2d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/trentm/python-markdown2/compare/2.4.10...2.5.2

Changelog: https://github.com/trentm/python-markdown2/blob/2.5.2/CHANGES.md
---
 .../python-modules/markdown2/default.nix      | 36 +++++++++----------
 1 file changed, 16 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/markdown2/default.nix b/pkgs/development/python-modules/markdown2/default.nix
index 25412d4c0009..832a20c670fd 100644
--- a/pkgs/development/python-modules/markdown2/default.nix
+++ b/pkgs/development/python-modules/markdown2/default.nix
@@ -2,51 +2,47 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  python,
+  latex2mathml,
   pygments,
+  pytestCheckHook,
   pythonOlder,
+  setuptools,
   wavedrom,
 }:
 
 buildPythonPackage rec {
   pname = "markdown2";
-  version = "2.4.10";
-  format = "setuptools";
+  version = "2.5.2";
+  pyproject = true;
 
-  disabled = pythonOlder "3.5";
+  disabled = pythonOlder "3.9";
 
-  # PyPI does not contain tests, so using GitHub instead.
   src = fetchFromGitHub {
     owner = "trentm";
     repo = "python-markdown2";
-    rev = version;
-    hash = "sha256-1Vs2OMQm/XBOEefV6W58X5hap91aTNuTx8UFf0285uk=";
+    tag = version;
+    hash = "sha256-SL93JEBBpiYqgCazRkPN5nFBidMpfnGLrHIe7EUwlAY=";
   };
 
-  nativeCheckInputs = [ pygments ];
+  build-system = [ setuptools ];
 
-  checkPhase = ''
-    runHook preCheck
+  pythonImportsCheck = [ "markdown2" ];
 
-    pushd test
-    ${python.interpreter} ./test.py -- -knownfailure
-    popd  # test
-
-    runHook postCheck
-  '';
+  nativeCheckInputs = [ pytestCheckHook ];
 
   optional-dependencies = {
     code_syntax_highlighting = [ pygments ];
     wavedrom = [ wavedrom ];
+    latex = [ latex2mathml ];
     all = lib.flatten (lib.attrValues (lib.filterAttrs (n: v: n != "all") optional-dependencies));
   };
 
-  meta = with lib; {
-    changelog = "https://github.com/trentm/python-markdown2/blob/${src.rev}/CHANGES.md";
+  meta = {
+    changelog = "https://github.com/trentm/python-markdown2/blob/${src.tag}/CHANGES.md";
     description = "Fast and complete Python implementation of Markdown";
     mainProgram = "markdown2";
     homepage = "https://github.com/trentm/python-markdown2";
-    license = licenses.mit;
-    maintainers = with maintainers; [ hbunke ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hbunke ];
   };
 }
