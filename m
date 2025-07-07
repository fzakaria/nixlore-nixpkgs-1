From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] kubescape: fix completion generation when cross compiling
Date: Mon, 07 Jul 2025 11:09:30 +0000
Message-ID: <423172.patch.089d3aa510e4@nixpkgs.nixlore.dev>
In-Reply-To: <423172@nixpkgs.nixlore.dev>
References: <423172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423172/commits/089d3aa510e488d18b8715767c68fa645bb57775
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubescape/package.nix | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ku/kubescape/package.nix b/pkgs/by-name/ku/kubescape/package.nix
index c46ca6f0a6fd..bb7edef00de8 100644
--- a/pkgs/by-name/ku/kubescape/package.nix
+++ b/pkgs/by-name/ku/kubescape/package.nix
@@ -1,11 +1,13 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
   git,
   writableTmpDirAsHomeHook,
   installShellFiles,
   versionCheckHook,
+  buildPackages,
 }:
 
 buildGoModule (finalAttrs: {
@@ -61,12 +63,20 @@ buildGoModule (finalAttrs: {
       --replace-fail "TestSetContextMetadata" "SkipSetContextMetadata"
   '';
 
-  postInstall = ''
-    installShellCompletion --cmd kubescape \
-      --bash <($out/bin/kubescape completion bash) \
-      --fish <($out/bin/kubescape completion fish) \
-      --zsh <($out/bin/kubescape completion zsh)
-  '';
+  postInstall =
+    let
+      kubescape =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          placeholder "out"
+        else
+          buildPackages.kubescape;
+    in
+    ''
+      installShellCompletion --cmd kubescape \
+        --bash <(${kubescape}/bin/kubescape completion bash) \
+        --fish <(${kubescape}/bin/kubescape completion fish) \
+        --zsh <(${kubescape}/bin/kubescape completion zsh)
+    '';
 
   doInstallCheck = true;
 
