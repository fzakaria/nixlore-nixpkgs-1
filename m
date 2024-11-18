From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python312Packages.sqlfmt: refactor
Date: Mon, 18 Nov 2024 15:36:59 +0000
Message-ID: <356997.patch.e3b12254fbdc@nixpkgs.nixlore.dev>
In-Reply-To: <356997@nixpkgs.nixlore.dev>
References: <356997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356997/commits/e3b12254fbdcb9b9e28dbfff274e6478265b8c8c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sqlfmt/default.nix         | 46 +++++++++++--------
 1 file changed, 26 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/sqlfmt/default.nix b/pkgs/development/python-modules/sqlfmt/default.nix
index 6b35dbcfc44f..3d191ea49208 100644
--- a/pkgs/development/python-modules/sqlfmt/default.nix
+++ b/pkgs/development/python-modules/sqlfmt/default.nix
@@ -1,17 +1,20 @@
 {
   lib,
+  black,
   buildPythonPackage,
-  fetchPypi,
+  click,
   fetchFromGitHub,
+  fetchPypi,
+  gitpython,
   importlib-metadata,
-  black,
-  poetry-core,
-  click,
   jinja2,
   platformdirs,
+  poetry-core,
+  pytest-asyncio,
+  pytestCheckHook,
+  pythonOlder,
   tomli,
   tqdm,
-  gitpython,
 }:
 
 buildPythonPackage rec {
@@ -19,6 +22,8 @@ buildPythonPackage rec {
   version = "0.23.3";
   pyproject = true;
 
+  disabled = pythonOlder "3.9";
+
   src = fetchFromGitHub {
     owner = "tconbeer";
     repo = "sqlfmt";
@@ -26,9 +31,9 @@ buildPythonPackage rec {
     hash = "sha256-kbluj29P1HwTaCYv1Myslak9s8FFm2e/eHdGgi3H4i0=";
   };
 
-  build-system = [
-    poetry-core
-  ];
+  pythonRelaxDeps = [ "platformdirs" ];
+
+  build-system = [ poetry-core ];
 
   dependencies = [
     click
@@ -40,25 +45,26 @@ buildPythonPackage rec {
   ];
 
   optional-dependencies = {
-    jinjafmt = [
-      black
-    ];
-    sqlfmt_primer = [
-      gitpython
-    ];
+    jinjafmt = [ black ];
+    sqlfmt_primer = [ gitpython ];
   };
 
-  pythonRelaxDeps = [
-    "platformdirs"
-  ];
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
-  pythonImportsCheck = [
-    "sqlfmt"
-  ];
+  preCheck = ''
+    export HOME=$(mktemp -d)
+    export PATH="$PATH:$out/bin";
+  '';
+
+  pythonImportsCheck = [ "sqlfmt" ];
 
   meta = {
     description = "Sqlfmt formats your dbt SQL files so you don't have to";
     homepage = "https://github.com/tconbeer/sqlfmt";
+    changelog = "https://github.com/tconbeer/sqlfmt/blob/${src.rev}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ pcboy ];
     mainProgram = "sqlfmt";
