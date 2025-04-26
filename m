From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] git-up: modernize, use gitMinimal
Date: Sat, 26 Apr 2025 15:37:46 +0000
Message-ID: <402064.patch.8179f88d4dba@nixpkgs.nixlore.dev>
In-Reply-To: <402064@nixpkgs.nixlore.dev>
References: <402064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402064/commits/8179f88d4dba78a3066e8b691a3653972bd21c4c
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-up/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gi/git-up/package.nix b/pkgs/by-name/gi/git-up/package.nix
index a63266e5e0c8..5e37304382db 100644
--- a/pkgs/by-name/gi/git-up/package.nix
+++ b/pkgs/by-name/gi/git-up/package.nix
@@ -3,7 +3,7 @@
   fetchPypi,
   python3Packages,
   writableTmpDirAsHomeHook,
-  git,
+  gitMinimal,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -21,12 +21,12 @@ python3Packages.buildPythonApplication rec {
     "termcolor"
   ];
 
-  nativeBuildInputs = with python3Packages; [
+  build-system = with python3Packages; [
     poetry-core
   ];
 
   # required in PATH for tool to work
-  propagatedBuildInputs = [ git ];
+  propagatedBuildInputs = [ gitMinimal ];
 
   dependencies = with python3Packages; [
     colorama
@@ -35,7 +35,7 @@ python3Packages.buildPythonApplication rec {
   ];
 
   nativeCheckInputs = [
-    git
+    gitMinimal
     python3Packages.pytest7CheckHook
     writableTmpDirAsHomeHook
   ];
