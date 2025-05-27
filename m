From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] typescript: prefer versionCheckHook rather than testers.testVersion
Date: Tue, 27 May 2025 09:52:50 +0000
Message-ID: <411350.patch.5a84d12c1d71@nixpkgs.nixlore.dev>
In-Reply-To: <411350@nixpkgs.nixlore.dev>
References: <411350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411350/commits/5a84d12c1d71ad5c4c4c1217b95283aca3d9edfa
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually simplify updating from 5.8.2 to 5.8.3 causes errors in the version check
---
 pkgs/by-name/ty/typescript/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ty/typescript/package.nix b/pkgs/by-name/ty/typescript/package.nix
index e95c9e79d893..ce6a4d89553a 100644
--- a/pkgs/by-name/ty/typescript/package.nix
+++ b/pkgs/by-name/ty/typescript/package.nix
@@ -2,8 +2,7 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
-  testers,
-  typescript,
+  versionCheckHook,
 }:
 
 buildNpmPackage rec {
@@ -23,11 +22,12 @@ buildNpmPackage rec {
 
   npmDepsHash = "sha256-ytdkxIjAd3UsU90o9IFZa5lGEv39zblBmgTTseVRGKQ=";
 
-  passthru.tests = {
-    version = testers.testVersion {
-      package = typescript;
-    };
-  };
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/tsc";
+  versionCheckProgramArg = "--version";
 
   meta = with lib; {
     description = "Superset of JavaScript that compiles to clean JavaScript output";
