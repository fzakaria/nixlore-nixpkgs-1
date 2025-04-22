From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rich-cli: fix build
Date: Tue, 22 Apr 2025 12:28:04 +0000
Message-ID: <400831.patch.4e6de4065092@nixpkgs.nixlore.dev>
In-Reply-To: <400831@nixpkgs.nixlore.dev>
References: <400831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400831/commits/4e6de4065092890204c7678ce92cf32d6e410038
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rich-cli/package.nix | 30 ++++++++++++++++++----------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ri/rich-cli/package.nix b/pkgs/by-name/ri/rich-cli/package.nix
index 93b4f94c37c6..7b98a06d3f89 100644
--- a/pkgs/by-name/ri/rich-cli/package.nix
+++ b/pkgs/by-name/ri/rich-cli/package.nix
@@ -1,11 +1,13 @@
 {
   lib,
+  python3Packages,
   fetchFromGitHub,
   fetchpatch,
-  python3,
+  versionCheckHook,
+  nix-update-script,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "rich-cli";
   version = "1.8.0";
   pyproject = true;
@@ -32,17 +34,15 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   pythonRelaxDeps = [
+    "rich"
     "textual"
   ];
 
-  build-system = with python3.pkgs; [
+  build-system = with python3Packages; [
     poetry-core
   ];
 
-  nativeBuildInputs = with python3.pkgs; [
-  ];
-
-  dependencies = with python3.pkgs; [
+  dependencies = with python3Packages; [
     click
     requests
     rich
@@ -50,15 +50,23 @@ python3.pkgs.buildPythonApplication rec {
     textual
   ];
 
-  pythonImportsCheck = [
-    "rich_cli"
+  pythonImportsCheck = [ "rich_cli" ];
+
+  nativeCheckInputs = [
+    versionCheckHook
   ];
+  versionCheckProgram = "${placeholder "out"}/bin/rich";
+  versionCheckProgramArg = "--version";
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
 
-  meta = with lib; {
+  meta = {
     description = "Command Line Interface to Rich";
     homepage = "https://github.com/Textualize/rich-cli";
     changelog = "https://github.com/Textualize/rich-cli/releases/tag/v${version}";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     maintainers = [ ];
     mainProgram = "rich";
   };
