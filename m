From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] terragrunt: 0.75.10 -> 0.76.1
Date: Fri, 14 Mar 2025 14:11:28 +0000
Message-ID: <389836.patch.c0ecec310521@nixpkgs.nixlore.dev>
In-Reply-To: <389836@nixpkgs.nixlore.dev>
References: <389836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389836/commits/c0ecec31052159431887fbb6e353a35192861110
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gruntwork-io/terragrunt/compare/refs/tags/v0.75.10...v0.76.1

Changelog: https://github.com/gruntwork-io/terragrunt/releases/tag/v0.76.1
---
 pkgs/by-name/te/terragrunt/package.nix | 25 +++++++++----------------
 1 file changed, 9 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/te/terragrunt/package.nix b/pkgs/by-name/te/terragrunt/package.nix
index c02f10f5b648..f84ef1fc2d5f 100644
--- a/pkgs/by-name/te/terragrunt/package.nix
+++ b/pkgs/by-name/te/terragrunt/package.nix
@@ -1,26 +1,26 @@
 {
   lib,
-  # Breaks with go 1.24 (see https://github.com/gruntwork-io/terragrunt/issues/4031)
-  # > 2025/03/17 13:30:44 internal error: package "bufio" without types was imported from "github.com/gruntwork-io/terragrunt/tf/getproviders"
-  # > tf/getproviders/lock.go:1: running "mockery": exit status 1
-  # > make: *** [Makefile:54: generate-mocks] Error 1
-  buildGo123Module,
+  buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
   go-mockery,
 }:
 
-buildGo123Module rec {
+buildGoModule rec {
   pname = "terragrunt";
-  version = "0.75.10";
+  version = "0.76.1";
 
   src = fetchFromGitHub {
     owner = "gruntwork-io";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-lnp1prffufVOG+XV7UAo9Rh3ALE//b87ioPgimgZ5S0=";
+    hash = "sha256-VYoqKowP7LivXTifl0Qv3OnVyaIhhuA28jrvkaLSPFA=";
   };
 
-  nativeBuildInputs = [ go-mockery ];
+  nativeBuildInputs = [
+    versionCheckHook
+    go-mockery
+  ];
 
   preBuild = ''
     make generate-mocks
@@ -39,13 +39,6 @@ buildGo123Module rec {
 
   doInstallCheck = true;
 
-  installCheckPhase = ''
-    runHook preInstallCheck
-    $out/bin/terragrunt --help
-    $out/bin/terragrunt --version | grep "v${version}"
-    runHook postInstallCheck
-  '';
-
   meta = with lib; {
     homepage = "https://terragrunt.gruntwork.io";
     changelog = "https://github.com/gruntwork-io/terragrunt/releases/tag/v${version}";
