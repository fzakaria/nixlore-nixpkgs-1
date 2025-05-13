From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/34] git-up: use `gitSetupHook`
Date: Tue, 13 May 2025 06:13:25 +0000
Message-ID: <406679.patch.4f34bb13be4a@nixpkgs.nixlore.dev>
In-Reply-To: <406679@nixpkgs.nixlore.dev>
References: <406679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406679/commits/4f34bb13be4a8c52c5dde966e15dc8c208e1b84d
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-up/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gi/git-up/package.nix b/pkgs/by-name/gi/git-up/package.nix
index 5e37304382db..68830d0ff231 100644
--- a/pkgs/by-name/gi/git-up/package.nix
+++ b/pkgs/by-name/gi/git-up/package.nix
@@ -2,8 +2,8 @@
   lib,
   fetchPypi,
   python3Packages,
-  writableTmpDirAsHomeHook,
   gitMinimal,
+  gitSetupHook,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -37,15 +37,9 @@ python3Packages.buildPythonApplication rec {
   nativeCheckInputs = [
     gitMinimal
     python3Packages.pytest7CheckHook
-    writableTmpDirAsHomeHook
+    gitSetupHook
   ];
 
-  # git fails without email address
-  preCheck = ''
-    git config --global user.email "nobody@example.com"
-    git config --global user.name "Nobody"
-  '';
-
   postInstall = ''
     rm -r $out/${python3Packages.python.sitePackages}/PyGitUp/tests
   '';
