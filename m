From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-aoc: use versionCheckHook
Date: Sun, 26 Jan 2025 19:03:15 +0000
Message-ID: <377069.patch.837dca01acd1@nixpkgs.nixlore.dev>
In-Reply-To: <377069@nixpkgs.nixlore.dev>
References: <377069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377069/commits/837dca01acd115562b323be1ff62bafe2d961b14
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-aoc/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-aoc/package.nix b/pkgs/by-name/ca/cargo-aoc/package.nix
index d71415c26a68..64fad81198c5 100644
--- a/pkgs/by-name/ca/cargo-aoc/package.nix
+++ b/pkgs/by-name/ca/cargo-aoc/package.nix
@@ -2,9 +2,8 @@
   lib,
   rustPlatform,
   fetchCrate,
-  testers,
+  versionCheckHook,
   nix-update-script,
-  cargo-aoc,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "cargo-aoc";
@@ -17,10 +16,11 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-LhPsiO0Fnx9Tf+itaaVaO1XgqM00m+UQMlUJYY8isXY=";
 
-  passthru = {
-    tests.version = testers.testVersion { package = cargo-aoc; };
-    updateScript = nix-update-script { };
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Simple CLI tool that aims to be a helper for Advent of Code";
