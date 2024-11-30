From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] forgejo-runner: use `versionCheckHook` for program version check
Date: Sat, 30 Nov 2024 19:45:48 +0000
Message-ID: <360535.patch.e41fbfb28030@nixpkgs.nixlore.dev>
In-Reply-To: <360535@nixpkgs.nixlore.dev>
References: <360535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360535/commits/e41fbfb28030b5e58d00cd5b0693d59af6072480
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/by-name/fo/forgejo-runner/package.nix | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo-runner/package.nix b/pkgs/by-name/fo/forgejo-runner/package.nix
index 296f1bc6e42b..4aa3a47351c0 100644
--- a/pkgs/by-name/fo/forgejo-runner/package.nix
+++ b/pkgs/by-name/fo/forgejo-runner/package.nix
@@ -1,9 +1,9 @@
-{ lib
-, buildGoModule
-, fetchFromGitea
-, testers
-, forgejo-runner
-, nixosTests
+{
+  lib,
+  buildGoModule,
+  fetchFromGitea,
+  nixosTests,
+  versionCheckHook,
 }:
 
 let
@@ -37,12 +37,13 @@ buildGoModule rec {
     "-skip ${lib.concatStringsSep "|" disabledTests}"
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
+  versionCheckProgramArg = [ "--version" ];
+
   passthru.tests = {
     inherit (nixosTests.forgejo) sqlite3;
-    version = testers.testVersion {
-      package = forgejo-runner;
-      version = src.rev;
-    };
   };
 
   meta = with lib; {
