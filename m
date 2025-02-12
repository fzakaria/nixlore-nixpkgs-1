From: "Marc Jakobi" <marc.jakobi@tiko.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zoxide: add nushell-integration test
Date: Wed, 12 Feb 2025 07:58:34 +0000
Message-ID: <381384.patch.55dec2a4a7f4@nixpkgs.nixlore.dev>
In-Reply-To: <381384@nixpkgs.nixlore.dev>
References: <381384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381384/commits/55dec2a4a7f40680a60031468942c7b57ea112fd
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zoxide/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/pkgs/by-name/zo/zoxide/package.nix b/pkgs/by-name/zo/zoxide/package.nix
index ac09a23bd3b1..877ea5379d04 100644
--- a/pkgs/by-name/zo/zoxide/package.nix
+++ b/pkgs/by-name/zo/zoxide/package.nix
@@ -3,10 +3,14 @@
   stdenv,
   fetchFromGitHub,
   rustPlatform,
+  runCommandLocal,
   withFzf ? true,
   fzf,
   installShellFiles,
   libiconv,
+  testers,
+  nushell,
+  zoxide,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -31,6 +35,28 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-4BXZ5NnwY2izzJFkPkECKvpuyFWfZ2CguybDDk0GDU0=";
 
+  passthru = {
+    tests = {
+      version = testers.testVersion {
+        package = zoxide;
+      };
+      nushell-integration =
+        runCommandLocal "test-${zoxide.name}-nushell-integration"
+          {
+            nativeBuildInputs = [
+              nushell
+              zoxide
+            ];
+            meta.platforms = nushell.meta.platforms;
+          }
+          ''
+            mkdir $out
+            nu -c "zoxide init nushell | save zoxide.nu"
+            nu -c "source zoxide.nu"
+          '';
+    };
+  };
+
   postInstall = ''
     installManPage man/man*/*
     installShellCompletion --cmd zoxide \
