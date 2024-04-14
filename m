From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] route-graph: format with nixfmt
Date: Sun, 14 Apr 2024 20:25:13 +0000
Message-ID: <304105.patch.b348c9785e46@nixpkgs.nixlore.dev>
In-Reply-To: <304105@nixpkgs.nixlore.dev>
References: <304105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304105/commits/b348c9785e46255da3485b81679bc5578227c44a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/route-graph/package.nix | 35 +++++++++++++------------
 1 file changed, 18 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ro/route-graph/package.nix b/pkgs/by-name/ro/route-graph/package.nix
index d0e13875fac1..c59f3f0da9f8 100644
--- a/pkgs/by-name/ro/route-graph/package.nix
+++ b/pkgs/by-name/ro/route-graph/package.nix
@@ -1,7 +1,8 @@
-{ lib
-, fetchFromGitHub
-, graphviz
-, python3
+{
+  lib,
+  fetchFromGitHub,
+  graphviz,
+  python3,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -16,29 +17,29 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-OOXLmHxWre5t4tysDXV23PTkyUG6Zcpanw0fVCOLFTM=";
   };
 
-  pythonRelaxDeps = [
-    "typing-extensions"
-  ];
+  pythonRelaxDeps = [ "typing-extensions" ];
 
   nativeBuildInputs = with python3.pkgs; [
     poetry-core
     pythonRelaxDepsHook
   ];
 
-  propagatedBuildInputs = [
-    graphviz
-  ] ++ (with python3.pkgs; [
-    scapy
-    typer
-    typing-extensions
-  ] ++ typer.optional-dependencies.standard);
+  propagatedBuildInputs =
+    [ graphviz ]
+    ++ (
+      with python3.pkgs;
+      [
+        scapy
+        typer
+        typing-extensions
+      ]
+      ++ typer.optional-dependencies.standard
+    );
 
   # Project has no tests
   doCheck = false;
 
-  pythonImportsCheck = [
-    "route_graph"
-  ];
+  pythonImportsCheck = [ "route_graph" ];
 
   meta = with lib; {
     description = "CLI tool for creating graphs of routes";
