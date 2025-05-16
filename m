From: =?utf-8?q?Yann_B=C3=BCchau?= <nobodyinperson@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] annextimelog: 0.14.0 -> 0.15.0
Date: Fri, 16 May 2025 09:27:46 +0000
Message-ID: <407567.patch.27dbbf575ff6@nixpkgs.nixlore.dev>
In-Reply-To: <407567@nixpkgs.nixlore.dev>
References: <407567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407567/commits/27dbbf575ff64c3643a7bce5ad3e3d01943c1c18
X-GitHub-Login: nobodyinperson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and add running tests
---
 pkgs/by-name/an/annextimelog/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/annextimelog/package.nix b/pkgs/by-name/an/annextimelog/package.nix
index e791ce9f7d8b..27b4c5afe9e2 100644
--- a/pkgs/by-name/an/annextimelog/package.nix
+++ b/pkgs/by-name/an/annextimelog/package.nix
@@ -18,14 +18,14 @@ let
 in
 python3.pkgs.buildPythonApplication rec {
   pname = "annextimelog";
-  version = "0.14.0";
+  version = "0.15.0";
   format = "pyproject";
 
   src = fetchFromGitLab {
     owner = "nobodyinperson";
     repo = "annextimelog";
     rev = "v${version}";
-    hash = "sha256-+3PkG33qKckagSVvVdqkypulO7uu5AMOv8fQiP8IUbs=";
+    hash = "sha256-RfqBtbfArFva3TVJGF4STx0QTio62qxXaM23lsLYLUg=";
   };
 
   pythonRelaxDeps = [ "rich" ];
@@ -33,12 +33,15 @@ python3.pkgs.buildPythonApplication rec {
   nativeBuildInputs =
     with python3.pkgs;
     [
+      unittestCheckHook
       setuptools
       wheel
       poetry-core
     ]
     ++ [ tzdata ];
 
+  unittestFlags = [ "-vb" ];
+
   propagatedBuildInputs = with python3.pkgs; [
     rich
   ];
