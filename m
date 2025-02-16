From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python312Packages.textual-textarea: cleanup
Date: Sun, 16 Feb 2025 12:32:16 +0000
Message-ID: <382551.patch.1e95f5e24c70@nixpkgs.nixlore.dev>
In-Reply-To: <382551@nixpkgs.nixlore.dev>
References: <382551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382551/commits/1e95f5e24c7041ba3c1a71654e48402355848666
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/textual-textarea/default.nix   | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/textual-textarea/default.nix b/pkgs/development/python-modules/textual-textarea/default.nix
index bdbcbe72571f..712e4e36cdcc 100644
--- a/pkgs/development/python-modules/textual-textarea/default.nix
+++ b/pkgs/development/python-modules/textual-textarea/default.nix
@@ -2,12 +2,17 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   poetry-core,
+
+  # dependencies
   pyperclip,
-  pytest-asyncio,
-  pytestCheckHook,
-  pythonOlder,
   textual,
+
+  # tests
+  pytestCheckHook,
+  pytest-asyncio,
 }:
 
 buildPythonPackage rec {
@@ -15,8 +20,6 @@ buildPythonPackage rec {
   version = "0.15.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "tconbeer";
     repo = "textual-textarea";
@@ -41,8 +44,8 @@ buildPythonPackage rec {
   ] ++ textual.optional-dependencies.syntax;
 
   nativeCheckInputs = [
-    pytest-asyncio
     pytestCheckHook
+    pytest-asyncio
   ];
 
   pythonImportsCheck = [ "textual_textarea" ];
