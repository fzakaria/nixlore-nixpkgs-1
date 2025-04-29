From: "Philippe Laflamme" <philippe.laflamme@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix: remove references to python3Packages
Date: Tue, 29 Apr 2025 04:35:32 +0000
Message-ID: <402730.patch.512692473d19@nixpkgs.nixlore.dev>
In-Reply-To: <402730@nixpkgs.nixlore.dev>
References: <402730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402730/commits/512692473d19f6bfab4c4d197c9aa1bf1e135d5b
X-GitHub-Login: plaflamme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hatch/unwrapped.nix | 34 ++++++++++++++++++++++++-----
 1 file changed, 28 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ha/hatch/unwrapped.nix b/pkgs/by-name/ha/hatch/unwrapped.nix
index 2a26b7173f88..ffef8a59cc0b 100644
--- a/pkgs/by-name/ha/hatch/unwrapped.nix
+++ b/pkgs/by-name/ha/hatch/unwrapped.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  python3Packages,
+  buildPythonApplication,
   fetchFromGitHub,
   replaceVars,
   git,
@@ -10,9 +10,31 @@
   writableTmpDirAsHomeHook,
   darwin,
   nix-update-script,
+  uv,
+  hatchling,
+  hatch-vcs,
+  click,
+  httpx,
+  hyperlink,
+  keyring,
+  packaging,
+  pexpect,
+  platformdirs,
+  rich,
+  shellingham,
+  tomli-w,
+  tomlkit,
+  userpath,
+  virtualenv,
+  zstandard,
+  binary,
+  pytestCheckHook,
+  pytest-mock,
+  pytest-xdist,
+  setuptools,
 }:
 
-python3Packages.buildPythonApplication rec {
+buildPythonApplication rec {
   pname = "hatch";
   version = "1.14.1";
   pyproject = true;
@@ -24,16 +46,16 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-101R5x4jAfMYrdE3OWWqGmkPWRI9rSMYr+Lye9NCbA4=";
   };
 
-  patches = [ (replaceVars ./paths.patch { uv = lib.getExe python3Packages.uv; }) ];
+  patches = [ (replaceVars ./paths.patch { uv = lib.getExe uv; }) ];
 
-  build-system = with python3Packages; [
+  build-system = [
     hatchling
     hatch-vcs
   ];
 
   pythonRemoveDeps = [ "uv" ];
 
-  dependencies = with python3Packages; [
+  dependencies = [
     click
     hatchling
     httpx
@@ -52,7 +74,7 @@ python3Packages.buildPythonApplication rec {
   ];
 
   nativeCheckInputs =
-    with python3Packages;
+
     [
       binary
       git
