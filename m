From: "happysalada\" (aider)" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] feat: Use fixed-output derivation for frontend dependencies
Date: Sat, 14 Sep 2024 22:42:55 +0000
Message-ID: <341928.patch.58ec2f70e0a8@nixpkgs.nixlore.dev>
In-Reply-To: <341928@nixpkgs.nixlore.dev>
References: <341928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341928/commits/58ec2f70e0a89dd5c0fbc384e5d4005507cf6890
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpt-researcher/package.nix | 24 ++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gp/gpt-researcher/package.nix b/pkgs/by-name/gp/gpt-researcher/package.nix
index 0b90b35937a1..62bb4de9c033 100644
--- a/pkgs/by-name/gp/gpt-researcher/package.nix
+++ b/pkgs/by-name/gp/gpt-researcher/package.nix
@@ -1,11 +1,20 @@
-{
-  lib,
-  python3,
-  fetchFromGitHub,
-  nodejs,
-  nodePackages,
+{ lib
+, python3
+, fetchFromGitHub
+, nodejs
+, mkYarnModules
 }:
 
+let
+  frontendDeps = mkYarnModules {
+    pname = "gpt-researcher-frontend-deps";
+    version = "3.1.3";
+    packageJSON = ./frontend/package.json;
+    yarnLock = ./frontend/yarn.lock;
+    yarnNix = ./frontend/yarn.nix;
+  };
+in
+
 python3.pkgs.buildPythonApplication rec {
   pname = "gpt-researcher";
   version = "3.1.3";
@@ -24,7 +33,6 @@ python3.pkgs.buildPythonApplication rec {
 
   nativeBuildInputs = [
     nodejs
-    nodePackages.npm
   ];
 
   dependencies = with python3.pkgs; [
@@ -63,8 +71,8 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   preBuild = ''
+    ln -s ${frontendDeps}/node_modules frontend/node_modules
     cd frontend
-    npm install
     npm run build
     cd ..
     mkdir -p gpt_researcher/static
