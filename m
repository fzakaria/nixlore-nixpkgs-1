From: "MarkTanui" <marktanui75@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] redocly: nixfmt the package expression
Date: Fri, 28 Mar 2025 06:01:58 +0000
Message-ID: <393902.patch.f8d75adedf59@nixpkgs.nixlore.dev>
In-Reply-To: <393902@nixpkgs.nixlore.dev>
References: <393902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393902/commits/f8d75adedf59d4ce991931a2ee961f9d9a8ac54b
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redocly/package.nix | 20 +++++---------------
 1 file changed, 5 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/re/redocly/package.nix b/pkgs/by-name/re/redocly/package.nix
index 263caa672c1e..45f883a9bf97 100644
--- a/pkgs/by-name/re/redocly/package.nix
+++ b/pkgs/by-name/re/redocly/package.nix
@@ -1,11 +1,4 @@
-{
-  lib,
-  nodejs,
-  buildNpmPackage,
-  fetchFromGitHub,
-  redocly,
-  testers,
-}:
+{ lib, nodejs, buildNpmPackage, fetchFromGitHub, redocly, testers, }:
 
 buildNpmPackage rec {
   pname = "redocly";
@@ -22,7 +15,7 @@ buildNpmPackage rec {
 
   npmBuildScript = "prepare";
 
-  nativeBuildInputs = [];
+  nativeBuildInputs = [ ];
 
   postBuild = ''
     npm --prefix packages/cli run copy-assets
@@ -50,15 +43,12 @@ buildNpmPackage rec {
     chmod +x $out/bin/redocly
   '';
 
-  passthru = {
-    tests.version = testers.testVersion {
-      package = redocly;
-    };
-  };
+  passthru = { tests.version = testers.testVersion { package = redocly; }; };
 
   meta = {
     changelog = "https://redocly.com/docs/cli/changelog/";
-    description = "Makes OpenAPI easy. Lint/validate to any standard, generate beautiful docs, and more";
+    description =
+      "Makes OpenAPI easy. Lint/validate to any standard, generate beautiful docs, and more";
     homepage = "https://github.com/Redocly/redocly-cli";
     license = lib.licenses.mit;
     mainProgram = "redocly";
