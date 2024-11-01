From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yamlfmt: refactor
Date: Fri, 01 Nov 2024 17:09:46 +0000
Message-ID: <352926.patch.91774627c2d8@nixpkgs.nixlore.dev>
In-Reply-To: <352926@nixpkgs.nixlore.dev>
References: <352926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352926/commits/91774627c2d863c196f13972ac04c40ff8218d49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/yamlfmt/default.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/yamlfmt/default.nix b/pkgs/development/tools/yamlfmt/default.nix
index 4798a5488fcc..039e54c1b130 100644
--- a/pkgs/development/tools/yamlfmt/default.nix
+++ b/pkgs/development/tools/yamlfmt/default.nix
@@ -1,4 +1,10 @@
-{ lib, buildGoModule, fetchFromGitHub, testers, yamlfmt }:
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  testers,
+  yamlfmt,
+}:
 
 buildGoModule rec {
   pname = "yamlfmt";
@@ -6,8 +12,8 @@ buildGoModule rec {
 
   src = fetchFromGitHub {
     owner = "google";
-    repo = pname;
-    rev = "v${version}";
+    repo = "yamlfmt";
+    rev = "refs/tags/v${version}";
     hash = "sha256-l9PtVaAKjtP9apTrKCkC1KDR0IXqLqinpj1onzSrPnI=";
   };
 
@@ -16,8 +22,8 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X main.version=${version}"
-    "-X main.commit=${src.rev}"
+    "-X=main.version=${version}"
+    "-X=main.commit=${src.rev}"
   ];
 
   passthru.tests.version = testers.testVersion {
@@ -27,6 +33,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "Extensible command line tool or library to format yaml files";
     homepage = "https://github.com/google/yamlfmt";
+    changelog = "https://github.com/google/yamlfmt/releases/tag/v${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ sno2wman ];
     mainProgram = "yamlfmt";
