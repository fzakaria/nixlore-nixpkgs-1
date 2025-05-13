From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/34] git-dive: use `gitSetupHook`
Date: Tue, 13 May 2025 06:13:27 +0000
Message-ID: <406679.patch.6dbee00f7ab5@nixpkgs.nixlore.dev>
In-Reply-To: <406679@nixpkgs.nixlore.dev>
References: <406679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406679/commits/6dbee00f7ab5770d2e05dc680a58cc320cac3b75
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-dive/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gi/git-dive/package.nix b/pkgs/by-name/gi/git-dive/package.nix
index c3190b1517b3..d60b98cf47f3 100644
--- a/pkgs/by-name/gi/git-dive/package.nix
+++ b/pkgs/by-name/gi/git-dive/package.nix
@@ -7,6 +7,7 @@
   oniguruma,
   zlib,
   gitMinimal,
+  gitSetupHook,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -16,7 +17,7 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "gitext-rs";
     repo = "git-dive";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-sy2qNFn8JLE173HVWfFXBx21jcx4kpFMwi9a0m38lso=";
   };
 
@@ -35,6 +36,7 @@ rustPlatform.buildRustPackage rec {
 
   nativeCheckInputs = [
     gitMinimal
+    gitSetupHook
   ];
 
   # don't use vendored libgit2
@@ -45,12 +47,6 @@ rustPlatform.buildRustPackage rec {
     "--skip=screenshot"
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-    git config --global user.name nixbld
-    git config --global user.email nixbld@example.com
-  '';
-
   env = {
     LIBGIT2_NO_VENDOR = 1;
     RUSTONIG_SYSTEM_LIBONIG = true;
