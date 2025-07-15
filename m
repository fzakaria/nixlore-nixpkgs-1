From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] ci/github-script: add gh dependency to dev shell
Date: Tue, 15 Jul 2025 12:58:06 +0000
Message-ID: <425415.patch.d86a01285206@nixpkgs.nixlore.dev>
In-Reply-To: <425415@nixpkgs.nixlore.dev>
References: <425415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425415/commits/d86a0128520651fbff964d4142285243238ab4c8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cdd1931ace63fb69056d7b1b978a5d866b981fe5)
---
 ci/github-script/README.md | 2 +-
 ci/github-script/shell.nix | 4 +++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/ci/github-script/README.md b/ci/github-script/README.md
index 8ffff0c40922..caf52eb5bba3 100644
--- a/ci/github-script/README.md
+++ b/ci/github-script/README.md
@@ -5,8 +5,8 @@ It provides a `nix-shell` environment to run and test these actions locally.
 
 To run any of the scripts locally:
 
-- Provide `gh` on `PATH` and make sure it's authenticated.
 - Enter `nix-shell` in `./ci/github-script`.
+- Ensure `gh` is authenticated.
 
 ## Labeler
 
diff --git a/ci/github-script/shell.nix b/ci/github-script/shell.nix
index dd84ba3ad73d..82f03de4b1a0 100644
--- a/ci/github-script/shell.nix
+++ b/ci/github-script/shell.nix
@@ -5,12 +5,14 @@
 
 pkgs.callPackage (
   {
-    mkShell,
+    gh,
     importNpmLock,
+    mkShell,
     nodejs,
   }:
   mkShell {
     packages = [
+      gh
       importNpmLock.hooks.linkNodeModulesHook
       nodejs
     ];
