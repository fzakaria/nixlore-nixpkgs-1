From: "Martyn Cross" <martyn@cross.gg>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode: add shell completions
Date: Mon, 14 Jul 2025 04:04:34 +0000
Message-ID: <424987.patch.687e2d9ac086@nixpkgs.nixlore.dev>
In-Reply-To: <424987@nixpkgs.nixlore.dev>
References: <424987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424987/commits/687e2d9ac086aff25788137f0cdece094467a86d
X-GitHub-Login: MXfive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencode/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 0177c0224b4a..195603f3b486 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -1,11 +1,13 @@
 {
-  lib,
-  stdenvNoCC,
   buildGoModule,
   bun,
   fetchFromGitHub,
   fetchurl,
+  installShellCompletions ? stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform,
+  installShellFiles,
+  lib,
   nix-update-script,
+  stdenvNoCC,
   testers,
   writableTmpDirAsHomeHook,
 }:
@@ -71,7 +73,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     nativeBuildInputs = [
       bun
       writableTmpDirAsHomeHook
-    ];
+    ] ++ lib.optional installShellCompletions installShellFiles;
 
     dontConfigure = true;
 
@@ -147,6 +149,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     mkdir -p $out/bin
     install -Dm755 opencode $out/bin/opencode
 
+    ${lib.optionalString installShellCompletions ''
+      installShellCompletion --cmd opencode \
+        --bash <($out/bin/opencode completion bash) \
+        --fish <($out/bin/opencode completion fish) \
+        --zsh <($out/bin/opencode completion zsh)
+    ''}
+
     runHook postInstall
   '';
 
