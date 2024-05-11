From: "Kris Budde" <kris@budd.ee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fix: exec shellCompletion only if not crosscompiled #308283
Date: Sat, 11 May 2024 08:49:51 +0000
Message-ID: <310785.patch.b83a7a9a7fe2@nixpkgs.nixlore.dev>
In-Reply-To: <310785@nixpkgs.nixlore.dev>
References: <310785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310785/commits/b83a7a9a7fe24b851859fd3f662b93eaee735a69
X-GitHub-Login: kbudde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/myks/package.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/my/myks/package.nix b/pkgs/by-name/my/myks/package.nix
index 267286f3691e..6fd19e6e8c51 100644
--- a/pkgs/by-name/my/myks/package.nix
+++ b/pkgs/by-name/my/myks/package.nix
@@ -1,4 +1,5 @@
-{ lib, buildGoModule, fetchFromGitHub, testers, installShellFiles, myks, }:
+{ lib, buildGoModule, fetchFromGitHub, testers, installShellFiles, myks, stdenv
+}:
 
 buildGoModule rec {
   pname = "myks";
@@ -29,15 +30,16 @@ buildGoModule rec {
 
   passthru.tests.version = testers.testVersion { package = myks; };
 
-  postInstall = ''
-    installShellCompletion --cmd myks \
-      --bash <($out/bin/myks completion bash) \
-      --zsh <($out/bin/myks completion zsh) \
-      --fish <($out/bin/myks completion fish)
-  '';
+  postInstall =
+    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd myks \
+        --bash <($out/bin/myks completion bash) \
+        --zsh <($out/bin/myks completion zsh) \
+        --fish <($out/bin/myks completion fish)
+    '';
 
   meta = with lib; {
-    changelog = "https://github.com/mykso/myks/blob/main/CHANGELOG.md";
+    changelog = "https://github.com/mykso/myks/blob/v${version}/CHANGELOG.md";
     description = "A configuration framework for Kubernetes applications";
     license = licenses.mit;
     homepage = "https://github.com/mykso/myks";
