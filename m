From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kics: 2.1.2 -> 2.1.3
Date: Mon, 14 Oct 2024 16:05:49 +0000
Message-ID: <348560.patch.909d333851f8@nixpkgs.nixlore.dev>
In-Reply-To: <348560@nixpkgs.nixlore.dev>
References: <348560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348560/commits/909d333851f83f8feceafc434e9bee4451e44f36
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Checkmarx/kics/releases/tag/v2.1.3
---
 pkgs/tools/admin/kics/default.nix | 35 ++++++++++++++++++-------------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/pkgs/tools/admin/kics/default.nix b/pkgs/tools/admin/kics/default.nix
index 205e439c2271..fcf25f542eb0 100644
--- a/pkgs/tools/admin/kics/default.nix
+++ b/pkgs/tools/admin/kics/default.nix
@@ -1,22 +1,23 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, testers
-, kics
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  kics,
+  testers,
 }:
 
 buildGoModule rec {
   pname = "kics";
-  version = "2.1.2";
+  version = "2.1.3";
 
   src = fetchFromGitHub {
     owner = "Checkmarx";
     repo = "kics";
-    rev = "v${version}";
-    hash = "sha256-UTDqsTW/niTvSTYInM5UD9f7RU3f5R4etuLvoTmNn/M=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-/trhDDY2jyN0o92fjy/ScEbYpcuBPPIaHx+wNW3cWA0=";
   };
 
-  vendorHash = "sha256-nUNpiXta+Om0Lmd9z0uaCctv2uBrPDsZ1fhHcd8sSWs=";
+  vendorHash = "sha256-coX8BenRrGijErDNheD9+vZLOKzMXkcwhIa3BuxrOCM=";
 
   subPackages = [ "cmd/console" ];
 
@@ -25,9 +26,10 @@ buildGoModule rec {
   '';
 
   ldflags = [
-    "-s" "-w"
-    "-X github.com/Checkmarx/kics/v2/internal/constants.SCMCommit=${version}"
-    "-X github.com/Checkmarx/kics/v2/internal/constants.Version=${version}"
+    "-s"
+    "-w"
+    "-X=github.com/Checkmarx/kics/v2/internal/constants.SCMCommit=${version}"
+    "-X=github.com/Checkmarx/kics/v2/internal/constants.Version=${version}"
   ];
 
   passthru.tests.version = testers.testVersion {
@@ -36,11 +38,14 @@ buildGoModule rec {
   };
 
   meta = with lib; {
-    description = ''
-      Find security vulnerabilities, compliance issues, and infrastructure misconfigurations early in the development
-      cycle of your infrastructure-as-code with KICS by Checkmarx.
+    description = "Tool to check for vulnerabilities and other issues";
+    longDescription = ''
+      Find security vulnerabilities, compliance issues, and
+      infrastructure misconfigurations early in the development
+      cycle of your infrastructure-as-code.
     '';
     homepage = "https://github.com/Checkmarx/kics";
+    changelog = "https://github.com/Checkmarx/kics/releases/tag/v${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ patryk4815 ];
     mainProgram = "kics";
