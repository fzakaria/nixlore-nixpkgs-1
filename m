From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/34] git-bug-migration: use `gitSetupHook`
Date: Tue, 13 May 2025 06:13:24 +0000
Message-ID: <406679.patch.592c11145ff4@nixpkgs.nixlore.dev>
In-Reply-To: <406679@nixpkgs.nixlore.dev>
References: <406679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406679/commits/592c11145ff47c4d29fd25049e365cba948d2d9e
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-bug-migration/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gi/git-bug-migration/package.nix b/pkgs/by-name/gi/git-bug-migration/package.nix
index 3763646a156d..89cd810691e4 100644
--- a/pkgs/by-name/gi/git-bug-migration/package.nix
+++ b/pkgs/by-name/gi/git-bug-migration/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   gitMinimal,
+  gitSetupHook,
 }:
 buildGoModule (finalAttrs: {
   pname = "git-bug-migration";
@@ -17,19 +18,16 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-Hid9OK91LNjLmDHam0ZlrVQopVOsqbZ+BH2rfQi5lS0=";
 
-  nativeCheckInputs = [ gitMinimal ];
+  nativeCheckInputs = [
+    gitSetupHook
+    gitMinimal
+  ];
 
   ldflags = [
     "-X main.GitExactTag=${finalAttrs.version}"
     "-X main.GitLastTag=${finalAttrs.version}"
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-    git config --global user.name 'Nixpkgs Test User'
-    git config --global user.email 'nobody@localhost'
-  '';
-
   meta = {
     description = "Tool for upgrading repositories using git-bug to new versions";
     homepage = "https://github.com/MichaelMure/git-bug-migration";
