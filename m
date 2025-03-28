From: "MarkTanui" <marktanui75@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] redocly: Fix formatting error
Date: Fri, 28 Mar 2025 06:01:59 +0000
Message-ID: <393902.patch.87eeaa9038ef@nixpkgs.nixlore.dev>
In-Reply-To: <393902@nixpkgs.nixlore.dev>
References: <393902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393902/commits/87eeaa9038ef568abcd05ab6a68dfee5b3b4f4e3
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redocly/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/redocly/package.nix b/pkgs/by-name/re/redocly/package.nix
index 45f883a9bf97..23af1ebe8d33 100644
--- a/pkgs/by-name/re/redocly/package.nix
+++ b/pkgs/by-name/re/redocly/package.nix
@@ -1,4 +1,11 @@
-{ lib, nodejs, buildNpmPackage, fetchFromGitHub, redocly, testers, }:
+{
+  lib,
+  nodejs,
+  buildNpmPackage,
+  fetchFromGitHub,
+  redocly,
+  testers,
+}:
 
 buildNpmPackage rec {
   pname = "redocly";
@@ -43,12 +50,13 @@ buildNpmPackage rec {
     chmod +x $out/bin/redocly
   '';
 
-  passthru = { tests.version = testers.testVersion { package = redocly; }; };
+  passthru = {
+    tests.version = testers.testVersion { package = redocly; };
+  };
 
   meta = {
     changelog = "https://redocly.com/docs/cli/changelog/";
-    description =
-      "Makes OpenAPI easy. Lint/validate to any standard, generate beautiful docs, and more";
+    description = "Makes OpenAPI easy. Lint/validate to any standard, generate beautiful docs, and more";
     homepage = "https://github.com/Redocly/redocly-cli";
     license = lib.licenses.mit;
     mainProgram = "redocly";
