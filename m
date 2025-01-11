From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-task: only generate shell completions when possible
Date: Sat, 11 Jan 2025 00:23:35 +0000
Message-ID: <372797.patch.624d136b93b8@nixpkgs.nixlore.dev>
In-Reply-To: <372797@nixpkgs.nixlore.dev>
References: <372797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372797/commits/624d136b93b854c8b0251907fc96618d00b7c1b5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-task/package.nix | 34 ++++++++++++++++-------------
 1 file changed, 19 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/go/go-task/package.nix b/pkgs/by-name/go/go-task/package.nix
index 8639df064de2..662ab8d64db9 100644
--- a/pkgs/by-name/go/go-task/package.nix
+++ b/pkgs/by-name/go/go-task/package.nix
@@ -1,10 +1,12 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, installShellFiles
-, testers
-, nix-update-script
-, go-task
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  testers,
+  nix-update-script,
+  go-task,
 }:
 
 buildGoModule rec {
@@ -34,14 +36,16 @@ buildGoModule rec {
 
   env.CGO_ENABLED = 0;
 
-  postInstall = ''
-    ln -s $out/bin/task $out/bin/go-task
-
-    installShellCompletion --cmd task \
-      --bash <($out/bin/task --completion bash) \
-      --fish <($out/bin/task --completion fish) \
-      --zsh <($out/bin/task --completion zsh)
-  '';
+  postInstall =
+    ''
+      ln -s $out/bin/task $out/bin/go-task
+    ''
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd task \
+        --bash <($out/bin/task --completion bash) \
+        --fish <($out/bin/task --completion fish) \
+        --zsh <($out/bin/task --completion zsh)
+    '';
 
   passthru = {
     tests = {
