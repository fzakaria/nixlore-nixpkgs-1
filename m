From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rospo: modernize
Date: Sun, 22 Jun 2025 13:06:12 +0000
Message-ID: <418987.patch.c9f2eef679a5@nixpkgs.nixlore.dev>
In-Reply-To: <418987@nixpkgs.nixlore.dev>
References: <418987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418987/commits/c9f2eef679a59e38f5c7d69cd4b6f4443e377a3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rospo/package.nix | 29 +++++++++++++++++++----------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ro/rospo/package.nix b/pkgs/by-name/ro/rospo/package.nix
index 498cacccd35c..c3b0323460e0 100644
--- a/pkgs/by-name/ro/rospo/package.nix
+++ b/pkgs/by-name/ro/rospo/package.nix
@@ -2,18 +2,19 @@
   lib,
   stdenv,
   buildGoModule,
+  buildPackages,
   fetchFromGitHub,
   installShellFiles,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "rospo";
   version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "ferama";
     repo = "rospo";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-xfCjRAsKJxtYeY2Mx+l1tDtqAF0SKjTCJCh1gCG+Rl8=";
   };
 
@@ -22,19 +23,27 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/ferama/rospo/cmd.Version=${version}"
+    "-X github.com/ferama/rospo/cmd.Version=${finalAttrs.version}"
   ];
 
   nativeBuildInputs = [ installShellFiles ];
 
   doCheck = false;
 
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd rospo \
-      --bash <($out/bin/rospo completion bash) \
-      --fish <($out/bin/rospo completion fish) \
-      --zsh <($out/bin/rospo completion zsh)
-  '';
+  postInstall =
+    let
+      rospoBin =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          placeholder "out"
+        else
+          buildPackages.rospo;
+    in
+    ''
+      installShellCompletion --cmd rospo \
+        --bash <(${rospoBin}/bin/rospo completion bash) \
+        --fish <(${rospoBin}/bin/rospo completion fish) \
+        --zsh <(${rospoBin}/bin/rospo completion zsh)
+    '';
 
   meta = {
     description = "Simple, reliable, persistent ssh tunnels with embedded ssh server";
@@ -43,4 +52,4 @@ buildGoModule rec {
     maintainers = with lib.maintainers; [ sikmir ];
     mainProgram = "rospo";
   };
-}
+})
