From: "Kris Budde" <kris@budd.ee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] add a version test
Date: Sat, 11 May 2024 08:49:50 +0000
Message-ID: <310785.patch.d123209adebe@nixpkgs.nixlore.dev>
In-Reply-To: <310785@nixpkgs.nixlore.dev>
References: <310785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310785/commits/d123209adebe964827a87f67d66e98e34e49c567
X-GitHub-Login: kbudde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/myks/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/my/myks/package.nix b/pkgs/by-name/my/myks/package.nix
index de097e907dc8..267286f3691e 100644
--- a/pkgs/by-name/my/myks/package.nix
+++ b/pkgs/by-name/my/myks/package.nix
@@ -1,10 +1,4 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  testers,
-  installShellFiles,
-}:
+{ lib, buildGoModule, fetchFromGitHub, testers, installShellFiles, myks, }:
 
 buildGoModule rec {
   pname = "myks";
@@ -33,6 +27,8 @@ buildGoModule rec {
 
   CGO_ENABLED = 0;
 
+  passthru.tests.version = testers.testVersion { package = myks; };
+
   postInstall = ''
     installShellCompletion --cmd myks \
       --bash <($out/bin/myks completion bash) \
