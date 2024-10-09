From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs-review: 2.10.5 -> 2.11.0
Date: Wed, 09 Oct 2024 06:27:37 +0000
Message-ID: <347428.patch.e9332484cb87@nixpkgs.nixlore.dev>
In-Reply-To: <347428@nixpkgs.nixlore.dev>
References: <347428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347428/commits/e9332484cb8732732897333bc28db52e79bde1aa
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Mic92/nixpkgs-review/compare/refs/tags/2.10.5...2.11.0

Changelog: https://github.com/Mic92/nixpkgs-review/releases/tag/2.11.0
---
 .../nixpkgs-review/default.nix                 | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/package-management/nixpkgs-review/default.nix b/pkgs/tools/package-management/nixpkgs-review/default.nix
index 895b4300ac45..bf3f8e39e219 100644
--- a/pkgs/tools/package-management/nixpkgs-review/default.nix
+++ b/pkgs/tools/package-management/nixpkgs-review/default.nix
@@ -9,6 +9,7 @@
   cacert,
   git,
   nix,
+  versionCheckHook,
 
   withAutocomplete ? true,
   withSandboxSupport ? false,
@@ -17,14 +18,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "nixpkgs-review";
-  version = "2.10.5";
+  version = "2.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Mic92";
     repo = "nixpkgs-review";
     rev = "refs/tags/${version}";
-    hash = "sha256-dRTKE8gkV298ZmMokyy3Ufer/Lp1GQYdEhIBoLhloEQ=";
+    hash = "sha256-QK9VTMh31aaY+DXHKVzSETMyzCD4jVw3d4ntBnmlkO8=";
   };
 
   build-system = [
@@ -57,8 +58,6 @@ python3Packages.buildPythonApplication rec {
       "--unset PYTHONPATH"
     ];
 
-  doCheck = false;
-
   postInstall = lib.optionalString withAutocomplete ''
     for cmd in nix-review nixpkgs-review; do
       installShellCompletion --cmd $cmd \
@@ -68,13 +67,18 @@ python3Packages.buildPythonApplication rec {
     done
   '';
 
-  meta = with lib; {
+  nativeCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = [ "--version" ];
+
+  meta = {
     changelog = "https://github.com/Mic92/nixpkgs-review/releases/tag/${version}";
     description = "Review pull-requests on https://github.com/NixOS/nixpkgs";
     homepage = "https://github.com/Mic92/nixpkgs-review";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     mainProgram = "nixpkgs-review";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       figsoda
       mic92
     ];
