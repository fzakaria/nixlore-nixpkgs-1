From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitlint: fix and cleanup
Date: Wed, 02 Apr 2025 13:23:41 +0000
Message-ID: <395485.patch.c0ae55310e0d@nixpkgs.nixlore.dev>
In-Reply-To: <395485@nixpkgs.nixlore.dev>
References: <395485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395485/commits/c0ae55310e0dc6b0b7d2a22838a45e63d232d632
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlint/package.nix | 27 ++++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/gi/gitlint/package.nix b/pkgs/by-name/gi/gitlint/package.nix
index a23e4476d90e..a66dc6a866da 100644
--- a/pkgs/by-name/gi/gitlint/package.nix
+++ b/pkgs/by-name/gi/gitlint/package.nix
@@ -1,15 +1,16 @@
 {
   lib,
-  buildPythonApplication,
+  python3Packages,
   fetchFromGitHub,
   gitMinimal,
-  python3,
+  versionCheckHook,
+  nix-update-script,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "gitlint";
   version = "0.19.1";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jorisroovers";
@@ -22,32 +23,36 @@ python3.pkgs.buildPythonApplication rec {
   # simplify the dependency handling
   sourceRoot = "${src.name}/gitlint-core";
 
-  nativeBuildInputs = with python3.pkgs; [
+  build-system = with python3Packages; [
     hatch-vcs
     hatchling
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3Packages; [
     arrow
     click
     sh
   ];
 
-  nativeCheckInputs = with python3.pkgs; [
+  nativeCheckInputs = [
     gitMinimal
-    pytestCheckHook
+    python3Packages.pytestCheckHook
+    versionCheckHook
   ];
+  versionCheckProgramArg = "--version";
 
   pythonImportsCheck = [
     "gitlint"
   ];
 
-  meta = with lib; {
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     description = "Linting for your git commit messages";
     homepage = "https://jorisroovers.com/gitlint/";
     changelog = "https://github.com/jorisroovers/gitlint/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       ethancedwards8
       fab
       matthiasbeyer
