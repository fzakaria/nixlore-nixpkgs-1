From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] ci/github-script: add gh dependency to dev shell
Date: Sun, 13 Jul 2025 17:52:45 +0000
Message-ID: <424872.patch.cdd1931ace63@nixpkgs.nixlore.dev>
In-Reply-To: <424872@nixpkgs.nixlore.dev>
References: <424872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424872/commits/cdd1931ace63fb69056d7b1b978a5d866b981fe5
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
