From: "Benjamin Kitt" <benjamin.kitt@lob.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] build(claude-squad): Add completions and install check
Date: Thu, 10 Jul 2025 21:21:05 +0000
Message-ID: <424155.patch.aa73f0b54ae6@nixpkgs.nixlore.dev>
In-Reply-To: <424155@nixpkgs.nixlore.dev>
References: <424155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424155/commits/aa73f0b54ae69271d73a6c85f7519418a5c86091
X-GitHub-Login: benjaminkitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Improves the packaging for claude-squad by:

- Adding shell completions for bash, fish, and zsh.
- Enabling an installation check to verify the binary after build.
- Correcting the supported platforms to unix-only.
---
 pkgs/by-name/cl/claude-squad/package.nix | 36 +++++++++++++-----------
 1 file changed, 20 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/cl/claude-squad/package.nix b/pkgs/by-name/cl/claude-squad/package.nix
index 93bae13526c3..4a87b85e26de 100644
--- a/pkgs/by-name/cl/claude-squad/package.nix
+++ b/pkgs/by-name/cl/claude-squad/package.nix
@@ -1,10 +1,5 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  tmux,
-  gh,
-}:
+{ lib, buildGoModule, fetchFromGitHub, installShellFiles, tmux, gh
+, versionCheckHook, }:
 
 buildGoModule (finalAttrs: {
   pname = "claude-squad";
@@ -19,27 +14,36 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-BduH6Vu+p5iFe1N5svZRsb9QuFlhf7usBjMsOtRn2nQ=";
 
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.version=${finalAttrs.version}"
-  ];
+  ldflags = [ "-w" "-X main.version=${finalAttrs.version}" ];
 
   nativeBuildInputs = [
-    tmux
-    gh
+    installShellFiles
+    # Prerequisites for claude-squad
+    tmux # terminal multiplexer for isolated agent sessions
+    gh # GitHub CLI for git workspace interactions
   ];
 
   postInstall = ''
     mv $out/bin/claude-squad $out/bin/cs
+
+    installShellCompletion --cmd cs \
+      --bash <($out/bin/cs completion bash) \
+      --fish <($out/bin/cs completion fish) \
+      --zsh <($out/bin/cs completion zsh)
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/cs";
+  versionCheckProgramArg = "version";
+
   meta = {
-    description = "Terminal application for managing multiple AI coding agents in isolated workspaces";
+    description =
+      "Terminal application for managing multiple AI coding agents in isolated workspaces";
     homepage = "https://github.com/smtg-ai/claude-squad";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ benjaminkitt ];
     mainProgram = "cs";
-    platforms = lib.platforms.unix ++ lib.platforms.darwin;
+    platforms = lib.platforms.unix;
   };
 })
