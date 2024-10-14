From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stern: 1.30.0 -> 1.31.0
Date: Mon, 14 Oct 2024 14:54:34 +0000
Message-ID: <348546.patch.44a9fdce36be@nixpkgs.nixlore.dev>
In-Reply-To: <348546@nixpkgs.nixlore.dev>
References: <348546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348546/commits/44a9fdce36be4e6265bd0a88f5330155a1b15328
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/stern/stern/releases/tag/v1.31.0

- nixfmt format
- add version test
- add meta.changelog
- replace sha256 with hash
- order attributes by alphabetical order and phases order
---
 .../networking/cluster/stern/default.nix      | 48 ++++++++++++++-----
 1 file changed, 35 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/networking/cluster/stern/default.nix b/pkgs/applications/networking/cluster/stern/default.nix
index eeacf4c0fe3a..b12003f8008a 100644
--- a/pkgs/applications/networking/cluster/stern/default.nix
+++ b/pkgs/applications/networking/cluster/stern/default.nix
@@ -1,27 +1,41 @@
-{ stdenv, lib, buildPackages, buildGoModule, fetchFromGitHub, installShellFiles }:
+{
+  buildGoModule,
+  buildPackages,
+  fetchFromGitHub,
+  installShellFiles,
+  lib,
+  stdenv,
+  stern,
+  testers,
+}:
 
 buildGoModule rec {
   pname = "stern";
-  version = "1.30.0";
+  version = "1.31.0";
 
   src = fetchFromGitHub {
     owner = "stern";
     repo = "stern";
     rev = "v${version}";
-    sha256 = "sha256-sqRPX+NC58mQi0wvs3u3Lb81LBntaY1FzzlY1TIiz18=";
+    hash = "sha256-1jwjd9enO2rQnC+04brzfJKSutnkWLMPyZD0wAqHBfg=";
   };
 
-  vendorHash = "sha256-RLcF7KfKtkwB+nWzaQb8Va9pau+TS2uE9AmJ0aFNsik=";
+  vendorHash = "sha256-IBOkx+y7EFQeQ0sumXiVRqKqHts4SOxB138Uz644cnc=";
 
   subPackages = [ "." ];
 
-  nativeBuildInputs = [ installShellFiles ];
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/stern/stern/cmd.version=${version}"
+  ];
 
-  ldflags = [ "-s" "-w" "-X github.com/stern/stern/cmd.version=${version}" ];
+  nativeBuildInputs = [ installShellFiles ];
 
-  postInstall = let
-    stern = if stdenv.buildPlatform.canExecute stdenv.hostPlatform then "$out" else buildPackages.stern;
-  in
+  postInstall =
+    let
+      stern = if stdenv.buildPlatform.canExecute stdenv.hostPlatform then "$out" else buildPackages.stern;
+    in
     ''
       for shell in bash zsh fish; do
         ${stern}/bin/stern --completion $shell > stern.$shell
@@ -29,11 +43,19 @@ buildGoModule rec {
       done
     '';
 
-  meta = with lib; {
+  passthru.tests.version = testers.testVersion {
+    package = stern;
+  };
+
+  meta = {
     description = "Multi pod and container log tailing for Kubernetes";
-    mainProgram = "stern";
+    changelog = "https://github.com/stern/stern/releases/tag/v${version}";
     homepage = "https://github.com/stern/stern";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ mbode preisschild ];
+    license = lib.licenses.asl20;
+    mainProgram = "stern";
+    maintainers = with lib.maintainers; [
+      mbode
+      preisschild
+    ];
   };
 }
