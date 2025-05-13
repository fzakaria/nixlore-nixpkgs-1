From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/34] committed: use `writableTmpDirAsHomeHook`
Date: Tue, 13 May 2025 06:13:39 +0000
Message-ID: <406679.patch.7204edcccf1c@nixpkgs.nixlore.dev>
In-Reply-To: <406679@nixpkgs.nixlore.dev>
References: <406679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406679/commits/7204edcccf1c6b10f3d2188ef6d8a1a57664353a
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/committed/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/co/committed/package.nix b/pkgs/by-name/co/committed/package.nix
index df84ee029ff9..f2bfd15de853 100644
--- a/pkgs/by-name/co/committed/package.nix
+++ b/pkgs/by-name/co/committed/package.nix
@@ -7,6 +7,7 @@
   nix-update-script,
   gitMinimal,
   gitSetupHook,
+  writableTmpDirAsHomeHook,
   libz,
 }:
 let
@@ -37,14 +38,9 @@ rustPlatform.buildRustPackage {
   nativeCheckInputs = [
     gitMinimal
     gitSetupHook
+    writableTmpDirAsHomeHook
   ];
 
-  # Ensure libgit2 can read user.name and user.email for `git_signature_default`.
-  # https://github.com/crate-ci/committed/blob/v1.1.5/crates/committed/tests/cmd.rs#L126
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
