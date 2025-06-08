From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] mergiraf: remove unused argument
Date: Sun, 08 Jun 2025 20:52:02 +0000
Message-ID: <415112.patch.a6990d5ac132@nixpkgs.nixlore.dev>
In-Reply-To: <415112@nixpkgs.nixlore.dev>
References: <415112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415112/commits/a6990d5ac1322064c55bec8c497a056c8aa98f82
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 07d2ebcb015b4a0d92631c35d05fe0b304d36116)
---
 pkgs/by-name/me/mergiraf/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/me/mergiraf/package.nix b/pkgs/by-name/me/mergiraf/package.nix
index 64df812e3231..07518fd42c72 100644
--- a/pkgs/by-name/me/mergiraf/package.nix
+++ b/pkgs/by-name/me/mergiraf/package.nix
@@ -1,5 +1,4 @@
 {
-  stdenv,
   lib,
   fetchFromGitea,
   rustPlatform,
@@ -24,14 +23,10 @@ rustPlatform.buildRustPackage rec {
   useFetchCargoVendor = true;
   cargoHash = "sha256-jShWfd3m9g6YlUFLOzlMPFtuXAAfjh+sBujCJ9F2Uj0=";
 
-  nativeCheckInputs = [
-    git
-  ];
+  nativeCheckInputs = [ git ];
 
   doInstallCheck = true;
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
   versionCheckProgramArg = "--version";
 
