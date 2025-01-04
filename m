From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/40] pre-commit: replace `git` with `gitMinimal`
Date: Sat, 04 Jan 2025 16:35:05 +0000
Message-ID: <370895.patch.fcff431ba53a@nixpkgs.nixlore.dev>
In-Reply-To: <370895@nixpkgs.nixlore.dev>
References: <370895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370895/commits/fcff431ba53a2aec882993bfc95a96fd926b6fec
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pre-commit/package.nix | 5 ++---
 pkgs/by-name/pr/pre-commit/tests.nix   | 4 ++--
 2 files changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pr/pre-commit/package.nix b/pkgs/by-name/pr/pre-commit/package.nix
index d071d53f7218..334ab8816faf 100644
--- a/pkgs/by-name/pr/pre-commit/package.nix
+++ b/pkgs/by-name/pr/pre-commit/package.nix
@@ -6,13 +6,12 @@
   cargo,
   coursier,
   dotnet-sdk,
-  git,
+  gitMinimal,
   glibcLocales,
   go,
   nodejs,
   perl,
   cabal-install,
-  testers,
   pre-commit,
 }:
 
@@ -50,7 +49,7 @@ buildPythonApplication rec {
     cargo
     coursier
     dotnet-sdk
-    git
+    gitMinimal
     glibcLocales
     go
     libiconv # For rust tests on Darwin
diff --git a/pkgs/by-name/pr/pre-commit/tests.nix b/pkgs/by-name/pr/pre-commit/tests.nix
index a1b40bc2d8cc..2c9de8cbfc6f 100644
--- a/pkgs/by-name/pr/pre-commit/tests.nix
+++ b/pkgs/by-name/pr/pre-commit/tests.nix
@@ -1,5 +1,5 @@
 {
-  git,
+  gitMinimal,
   pre-commit,
   runCommand,
   testers,
@@ -9,7 +9,7 @@
     runCommand "check-meta-hooks"
       {
         nativeBuildInputs = [
-          git
+          gitMinimal
           pre-commit
         ];
       }
