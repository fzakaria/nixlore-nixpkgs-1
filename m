From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/34] committed: use `gitSetupHook`
Date: Tue, 13 May 2025 06:13:26 +0000
Message-ID: <406679.patch.2405684c8b3d@nixpkgs.nixlore.dev>
In-Reply-To: <406679@nixpkgs.nixlore.dev>
References: <406679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406679/commits/2405684c8b3d1c0a7b0718a2fefeab56e3affce6
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/committed/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/committed/package.nix b/pkgs/by-name/co/committed/package.nix
index 8cde17a8e4f3..df84ee029ff9 100644
--- a/pkgs/by-name/co/committed/package.nix
+++ b/pkgs/by-name/co/committed/package.nix
@@ -5,7 +5,8 @@
   rustPlatform,
   versionCheckHook,
   nix-update-script,
-  git,
+  gitMinimal,
+  gitSetupHook,
   libz,
 }:
 let
@@ -34,15 +35,14 @@ rustPlatform.buildRustPackage {
   ];
 
   nativeCheckInputs = [
-    git
+    gitMinimal
+    gitSetupHook
   ];
 
   # Ensure libgit2 can read user.name and user.email for `git_signature_default`.
   # https://github.com/crate-ci/committed/blob/v1.1.5/crates/committed/tests/cmd.rs#L126
   preCheck = ''
     export HOME=$(mktemp -d)
-    git config --global user.name nobody
-    git config --global user.email no@where
   '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
