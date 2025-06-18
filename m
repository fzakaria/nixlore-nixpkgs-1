From: "Abhishek Singh" <abhisheksingh0x558@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-parallel: remove linux platform restriction
Date: Wed, 18 Jun 2025 13:11:09 +0000
Message-ID: <417839.patch.02e74dfd6dad@nixpkgs.nixlore.dev>
In-Reply-To: <417839@nixpkgs.nixlore.dev>
References: <417839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417839/commits/02e74dfd6dade15eba110f0969b3f7c1896b7ca3
X-GitHub-Login: abhisheksingh0x558
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add version check
- add update script
---
 pkgs/by-name/ru/rust-parallel/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rust-parallel/package.nix b/pkgs/by-name/ru/rust-parallel/package.nix
index 76ca93565f68..eef06ce127c0 100644
--- a/pkgs/by-name/ru/rust-parallel/package.nix
+++ b/pkgs/by-name/ru/rust-parallel/package.nix
@@ -3,6 +3,8 @@
   fetchFromGitHub,
   lib,
   rustPlatform,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -32,12 +34,17 @@ rustPlatform.buildRustPackage rec {
     "--skip=runs_regex_from_input_file_badline_j1"
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Rust shell tool to run commands in parallel with a similar interface to GNU parallel";
     homepage = "https://github.com/aaronriekenberg/rust-parallel";
     license = lib.licenses.mit;
     mainProgram = "rust-parallel";
     maintainers = with lib.maintainers; [ sedlund ];
-    platforms = lib.platforms.linux;
   };
 }
