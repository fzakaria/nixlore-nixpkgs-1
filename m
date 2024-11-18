From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python312Packages.textual-textarea: refactor
Date: Mon, 18 Nov 2024 15:36:56 +0000
Message-ID: <356997.patch.201985dc663e@nixpkgs.nixlore.dev>
In-Reply-To: <356997@nixpkgs.nixlore.dev>
References: <356997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356997/commits/201985dc663e4c0fd2e09d120c56c06608cc32be
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- enable tests
- add changelog to meta
---
 .../textual-textarea/default.nix              | 32 ++++++++++++-------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/textual-textarea/default.nix b/pkgs/development/python-modules/textual-textarea/default.nix
index 9b06ffc1a3c9..fb8639a84302 100644
--- a/pkgs/development/python-modules/textual-textarea/default.nix
+++ b/pkgs/development/python-modules/textual-textarea/default.nix
@@ -1,9 +1,12 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   poetry-core,
   pyperclip,
+  pytest-asyncio,
+  pytestCheckHook,
+  pythonOlder,
   textual,
 }:
 
@@ -12,28 +15,33 @@ buildPythonPackage rec {
   version = "0.14.4";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "textual_textarea";
-    inherit version;
-    hash = "sha256-VgSJF5sZQmuFRrhSF1Cs3iL1cCGzr8CLBkNVcEj7cxU=";
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "tconbeer";
+    repo = "textual-textarea";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-tmbSCU1VgxR9aXG22UVpweD71dVmhKSRBTDm1Gf33jM=";
   };
 
-  build-system = [
-    poetry-core
-  ];
+  build-system = [ poetry-core ];
 
   dependencies = [
     pyperclip
     textual
-  ];
+  ] ++ textual.optional-dependencies.syntax;
 
-  pythonImportsCheck = [
-    "textual_textarea"
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
   ];
 
+  pythonImportsCheck = [ "textual_textarea" ];
+
   meta = {
     description = "A text area (multi-line input) with syntax highlighting for Textual";
-    homepage = "https://pypi.org/project/textual-textarea/";
+    homepage = "https://github.com/tconbeer/textual-textarea";
+    changelog = "https://github.com/tconbeer/textual-textarea/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ pcboy ];
   };
