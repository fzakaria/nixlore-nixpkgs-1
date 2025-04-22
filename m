From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] seagoat: 0.54.6 -> 0.54.9
Date: Tue, 22 Apr 2025 11:52:05 +0000
Message-ID: <400824.patch.76f3fb0d8807@nixpkgs.nixlore.dev>
In-Reply-To: <400824@nixpkgs.nixlore.dev>
References: <400824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400824/commits/76f3fb0d8807c6d4858a80a0c4457c499171c451
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kantord/SeaGOAT/compare/refs/tags/v0.54.6...refs/tags/v0.54.9

Changelog: https://github.com/kantord/SeaGOAT/blob/v0.54.9/CHANGELOG.md
---
 pkgs/by-name/se/seagoat/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/seagoat/package.nix b/pkgs/by-name/se/seagoat/package.nix
index 2eedb9e44083..1333a7ed4f72 100644
--- a/pkgs/by-name/se/seagoat/package.nix
+++ b/pkgs/by-name/se/seagoat/package.nix
@@ -7,18 +7,21 @@
   gitMinimal,
   ripgrep,
   writableTmpDirAsHomeHook,
+
+  versionCheckHook,
+  nix-update-script,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "seagoat";
-  version = "0.54.6";
+  version = "0.54.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kantord";
     repo = "SeaGOAT";
     tag = "v${version}";
-    hash = "sha256-KEFA1DUfsJpeNkWui/WKazImGCSwTFlPD8qsGFJNtr0=";
+    hash = "sha256-BfZbYQ6ylMj8cn7q2AavU570/ci83ffdDbeB+F/wZlk=";
   };
 
   build-system = [ python3Packages.poetry-core ];
@@ -26,6 +29,7 @@ python3Packages.buildPythonApplication rec {
   pythonRelaxDeps = [
     "chromadb"
     "psutil"
+    "setuptools"
   ];
 
   dependencies = with python3Packages; [
@@ -59,8 +63,10 @@ python3Packages.buildPythonApplication rec {
     ++ [
       gitMinimal
       ripgrep
+      versionCheckHook
       writableTmpDirAsHomeHook
     ];
+  versionCheckProgramArg = "--version";
 
   disabledTests = import ./failing_tests.nix;
 
@@ -80,6 +86,10 @@ python3Packages.buildPythonApplication rec {
       --prefix PATH : "${ripgrep}/bin"
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Local-first semantic code search engine";
     homepage = "https://kantord.github.io/SeaGOAT/";
