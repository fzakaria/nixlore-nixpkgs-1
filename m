From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] angular-language-server: 18.2.0 -> 19.0.3
Date: Thu, 05 Dec 2024 08:58:59 +0000
Message-ID: <362010.patch.b42ddfeac3dc@nixpkgs.nixlore.dev>
In-Reply-To: <362010@nixpkgs.nixlore.dev>
References: <362010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362010/commits/b42ddfeac3dcc4e2f49a9247aa554b0ce36960a3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 617c502f9804c88037b6947f0bafde148eca2714)
---
 pkgs/by-name/an/angular-language-server/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/angular-language-server/package.nix b/pkgs/by-name/an/angular-language-server/package.nix
index 0cf1776ee82e..016c2f64639f 100644
--- a/pkgs/by-name/an/angular-language-server/package.nix
+++ b/pkgs/by-name/an/angular-language-server/package.nix
@@ -9,16 +9,17 @@
   writeShellApplication,
   curl,
   common-updater-scripts,
+  jq,
   unzip,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "angular-language-server";
-  version = "18.2.0";
+  version = "19.0.3";
   src = fetchurl {
     name = "angular-language-server-${finalAttrs.version}.zip";
     url = "https://github.com/angular/vscode-ng-language-service/releases/download/v${finalAttrs.version}/ng-template.vsix";
-    hash = "sha256-rl04nqSSBMjZfPW8Y+UtFLFLDFd5FSxJs3S937mhDWE=";
+    hash = "sha256-QVvXwzSaj5wMYEwMMXGJwRwg7v6HdB0JKLkQiUNR0y4=";
   };
 
   nativeBuildInputs = [
@@ -56,6 +57,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       runtimeInputs = [
         curl
         common-updater-scripts
+        jq
       ];
       text = ''
         if [ -z "''${GITHUB_TOKEN:-}" ]; then
