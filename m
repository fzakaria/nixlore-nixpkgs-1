From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] dust: add versionCheckHook
Date: Wed, 04 Jun 2025 21:31:16 +0000
Message-ID: <414061.patch.4a807cc37782@nixpkgs.nixlore.dev>
In-Reply-To: <414061@nixpkgs.nixlore.dev>
References: <414061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414061/commits/4a807cc37782ae7c00e57c083bf3e076b2a42163
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f10d01c45a2df6662d460d36e82183a634becb67)
---
 pkgs/by-name/du/dust/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/du/dust/package.nix b/pkgs/by-name/du/dust/package.nix
index 60a2b9b47dac..824561c36c4b 100644
--- a/pkgs/by-name/du/dust/package.nix
+++ b/pkgs/by-name/du/dust/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   rustPlatform,
   installShellFiles,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -36,6 +37,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellCompletion completions/dust.{bash,fish} --zsh completions/_dust
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/dust";
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
   meta = {
     description = "du + rust = dust. Like du but more intuitive";
     homepage = "https://github.com/bootandy/dust";
