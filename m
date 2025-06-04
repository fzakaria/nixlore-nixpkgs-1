From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] dust: add updateScript
Date: Wed, 04 Jun 2025 21:31:17 +0000
Message-ID: <414061.patch.6aa7d3c0baba@nixpkgs.nixlore.dev>
In-Reply-To: <414061@nixpkgs.nixlore.dev>
References: <414061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414061/commits/6aa7d3c0babaf6c3db2d16261635839e2f85681d
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b8f6858e45ea7b4ce568fa305918fd3f060b2625)
---
 pkgs/by-name/du/dust/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/du/dust/package.nix b/pkgs/by-name/du/dust/package.nix
index 824561c36c4b..fbb8e932daa8 100644
--- a/pkgs/by-name/du/dust/package.nix
+++ b/pkgs/by-name/du/dust/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   installShellFiles,
   versionCheckHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -42,6 +43,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "du + rust = dust. Like du but more intuitive";
     homepage = "https://github.com/bootandy/dust";
