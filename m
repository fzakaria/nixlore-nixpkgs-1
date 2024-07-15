From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] shellcheck-sarif: testers.testVersion -> versionCheckHook
Date: Mon, 15 Jul 2024 18:46:43 +0000
Message-ID: <327454.patch.e52dcd90a446@nixpkgs.nixlore.dev>
In-Reply-To: <327454@nixpkgs.nixlore.dev>
References: <327454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327454/commits/e52dcd90a446082c63b2df97e2986cebb625871a
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this results in less ugly recursion
---
 pkgs/by-name/sh/shellcheck-sarif/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sh/shellcheck-sarif/package.nix b/pkgs/by-name/sh/shellcheck-sarif/package.nix
index 245c1c7b9efe..1a3e8ef4a358 100644
--- a/pkgs/by-name/sh/shellcheck-sarif/package.nix
+++ b/pkgs/by-name/sh/shellcheck-sarif/package.nix
@@ -2,8 +2,7 @@
   lib,
   fetchCrate,
   rustPlatform,
-  shellcheck-sarif,
-  testers,
+  versionCheckHook,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "shellcheck-sarif";
@@ -16,9 +15,8 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-kkSTRoouuIh4Bsh+zqhtTwIGLxDE+3u8SuP+8i+lw5Q=";
 
-  passthru = {
-    tests.version = testers.testVersion { package = shellcheck-sarif; };
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
   meta = {
     description = "CLI tool to convert shellcheck diagnostics into SARIF";
