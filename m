From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tandoor-recipes: Add runtime dependency to main program
Date: Sun, 11 Feb 2024 09:32:37 +0000
Message-ID: <287978.patch.303869cf2213@nixpkgs.nixlore.dev>
In-Reply-To: <287978@nixpkgs.nixlore.dev>
References: <287978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287978/commits/303869cf22136b0e87f64021172e2a28427aab59
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plus test to verify executing the main command.
---
 pkgs/applications/misc/tandoor-recipes/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/misc/tandoor-recipes/default.nix b/pkgs/applications/misc/tandoor-recipes/default.nix
index dbf5500494c4..b3416c7c8c27 100644
--- a/pkgs/applications/misc/tandoor-recipes/default.nix
+++ b/pkgs/applications/misc/tandoor-recipes/default.nix
@@ -3,6 +3,8 @@
 , python3
 , fetchFromGitHub
 , fetchpatch
+, runCommand
+, tandoor-recipes
 }:
 let
   python = python3.override {
@@ -155,6 +157,9 @@ python.pkgs.pythonPackages.buildPythonPackage rec {
 
     tests = {
       inherit (nixosTests) tandoor-recipes;
+      runTandoorRecipes = runCommand "run-${pname}" {} ''
+        DEBUG_TOOLBAR=0 ${tandoor-recipes}/bin/tandoor-recipes > $out
+      '';
     };
   };
 
