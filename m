From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.lexilang: refactor
Date: Mon, 22 Jan 2024 08:27:34 +0000
Message-ID: <282824.patch.e24ab6f6bf97@nixpkgs.nixlore.dev>
In-Reply-To: <282824@nixpkgs.nixlore.dev>
References: <282824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282824/commits/e24ab6f6bf97bd51283ef922c60209536136324e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lexilang/default.nix       | 21 +++++++++++--------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/lexilang/default.nix b/pkgs/development/python-modules/lexilang/default.nix
index 8577cb521196..5bd64ae8b760 100644
--- a/pkgs/development/python-modules/lexilang/default.nix
+++ b/pkgs/development/python-modules/lexilang/default.nix
@@ -1,9 +1,9 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, setuptools
-, pytestCheckHook
 , python
+, pythonOlder
+, setuptools
 }:
 
 buildPythonPackage rec {
@@ -11,10 +11,12 @@ buildPythonPackage rec {
   version = "1.0.1";
   pyproject = true;
 
+  disabled = pythonOlder "3.8";
+
   src = fetchFromGitHub {
     owner = "LibreTranslate";
     repo = "LexiLang";
-    rev = "v${version}";
+    rev = "refs/tags/v${version}";
     hash = "sha256-TLkaqCE9NDjN2XuYOUkeeWIRcqkxrdg31fS4mEnlcEo=";
   };
 
@@ -22,20 +24,21 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
-
   checkPhase = ''
     runHook preCheck
     ${python.interpreter} test.py
     runHook postCheck
   '';
 
+  pythonImportsCheck = [
+    "lexilang"
+  ];
+
   meta = with lib; {
-    description = "Simple, fast dictionary-based language detector for short texts";
+    description = "Dictionary-based language detector for short texts";
     homepage = "https://github.com/LibreTranslate/LexiLang";
+    changelog = "https://github.com/LibreTranslate/LexiLang/releases/tag/v${version}";
     license = licenses.agpl3Only;
-    maintainers = with maintainers; [ izorkin ];
+    maintainers = with maintainers; [ fab izorkin ];
   };
 }
