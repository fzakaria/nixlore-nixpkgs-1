From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smpmgr: cleanup
Date: Fri, 11 Apr 2025 06:15:20 +0000
Message-ID: <397875.patch.c19e2e3541ac@nixpkgs.nixlore.dev>
In-Reply-To: <397875@nixpkgs.nixlore.dev>
References: <397875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397875/commits/c19e2e3541acccacc40d5653afb365c0fa30373f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smpmgr/package.nix | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/sm/smpmgr/package.nix b/pkgs/by-name/sm/smpmgr/package.nix
index a7c6be3a41f7..cbcc7e673820 100644
--- a/pkgs/by-name/sm/smpmgr/package.nix
+++ b/pkgs/by-name/sm/smpmgr/package.nix
@@ -20,7 +20,11 @@ python3Packages.buildPythonApplication rec {
   build-system = with python3Packages; [
     poetry-core
     poetry-dynamic-versioning
-    setuptools
+  ];
+
+  pythonRelaxDeps = [
+    "typer"
+    "smpclient"
   ];
 
   dependencies = with python3Packages; [
@@ -33,17 +37,9 @@ python3Packages.buildPythonApplication rec {
     pytestCheckHook
     versionCheckHook
   ];
+  versionCheckProgramArg = "--version";
 
-  pythonRelaxDeps = [
-    "typer"
-    "smpclient"
-  ];
-
-  versionCheckProgramArg = [ "--version" ];
-
-  pythonImportsCheck = [
-    "smpmgr"
-  ];
+  pythonImportsCheck = [ "smpmgr" ];
 
   meta = {
     description = "Simple Management Protocol (SMP) Manager for remotely managing MCU firmware";
