From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] mergiraf: add updateScript
Date: Sun, 08 Jun 2025 20:52:05 +0000
Message-ID: <415112.patch.16ed9a5b74c6@nixpkgs.nixlore.dev>
In-Reply-To: <415112@nixpkgs.nixlore.dev>
References: <415112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415112/commits/16ed9a5b74c66ba6961fb7f989e7e77ffa8a9641
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b27e729739d302b9ef59a3687f9f8304580a3270)
---
 pkgs/by-name/me/mergiraf/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/me/mergiraf/package.nix b/pkgs/by-name/me/mergiraf/package.nix
index a0578e7295de..b68794033f6f 100644
--- a/pkgs/by-name/me/mergiraf/package.nix
+++ b/pkgs/by-name/me/mergiraf/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitea,
   rustPlatform,
+  nix-update-script,
 
   # native check inputs
   git,
@@ -30,6 +31,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   versionCheckProgramArg = "--version";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Syntax-aware git merge driver for a growing collection of programming languages and file formats";
     homepage = "https://mergiraf.org/";
