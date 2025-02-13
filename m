From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.textual-dev: add missing dependency
Date: Thu, 13 Feb 2025 18:15:00 +0000
Message-ID: <381825.patch.87eeb667b55d@nixpkgs.nixlore.dev>
In-Reply-To: <381825@nixpkgs.nixlore.dev>
References: <381825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381825/commits/87eeb667b55d2aa433ee612707b273f60d8e560f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/textual-dev/default.nix    | 24 +++++++++++--------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/textual-dev/default.nix b/pkgs/development/python-modules/textual-dev/default.nix
index d1a78f756c99..45952a87842c 100644
--- a/pkgs/development/python-modules/textual-dev/default.nix
+++ b/pkgs/development/python-modules/textual-dev/default.nix
@@ -1,14 +1,19 @@
 {
   lib,
-  aiohttp,
   buildPythonPackage,
-  click,
   fetchFromGitHub,
-  msgpack,
+
+  # build-system
   poetry-core,
-  pythonOlder,
+
+  # dependencies
+  aiohttp,
+  click,
+  msgpack,
   textual,
+  textual-serve,
   typing-extensions,
+  versionCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -16,8 +21,6 @@ buildPythonPackage rec {
   version = "1.7.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "Textualize";
     repo = "textual-dev";
@@ -32,6 +35,7 @@ buildPythonPackage rec {
     click
     msgpack
     textual
+    textual-serve
     typing-extensions
   ];
 
@@ -40,12 +44,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "textual_dev" ];
 
-  meta = with lib; {
+  meta = {
     description = "Development tools for Textual";
     homepage = "https://github.com/Textualize/textual-dev";
-    changelog = "https://github.com/Textualize/textual-dev/releases/tag/${src.tag}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ yannip ];
+    changelog = "https://github.com/Textualize/textual-dev/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yannip ];
     mainProgram = "textual";
   };
 }
