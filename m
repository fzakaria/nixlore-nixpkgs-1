From: "Benjamin Kitt" <benjamin.kitt@lob.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Updates claude-squad to version 1.0.10
Date: Thu, 10 Jul 2025 21:21:06 +0000
Message-ID: <424155.patch.58e5cb37746e@nixpkgs.nixlore.dev>
In-Reply-To: <424155@nixpkgs.nixlore.dev>
References: <424155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424155/commits/58e5cb37746ec8ee45d5420a1d780d31dcef411d
X-GitHub-Login: benjaminkitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disables the check phase for the build. The tests require a writable filesystem for git worktrees, which is incompatible with the sandboxed build environment.
---
 pkgs/by-name/cl/claude-squad/package.nix | 26 +++++++++++++++++-------
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/cl/claude-squad/package.nix b/pkgs/by-name/cl/claude-squad/package.nix
index 4a87b85e26de..1908163872b7 100644
--- a/pkgs/by-name/cl/claude-squad/package.nix
+++ b/pkgs/by-name/cl/claude-squad/package.nix
@@ -1,20 +1,33 @@
-{ lib, buildGoModule, fetchFromGitHub, installShellFiles, tmux, gh
-, versionCheckHook, }:
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  tmux,
+  gh,
+  versionCheckHook,
+}:
 
 buildGoModule (finalAttrs: {
   pname = "claude-squad";
-  version = "1.0.8";
+  version = "1.0.10";
 
   src = fetchFromGitHub {
     owner = "smtg-ai";
     repo = "claude-squad";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mzW9Z+QN4EQ3JLFD3uTDT2/c+ZGLzMqngl3o5TVBZN0=";
+    hash = "sha256-oXjVMcobJ4sLh7m9Zc2EAKAL90FZ/3NkA5byfDXJnSk=";
   };
 
   vendorHash = "sha256-BduH6Vu+p5iFe1N5svZRsb9QuFlhf7usBjMsOtRn2nQ=";
 
-  ldflags = [ "-w" "-X main.version=${finalAttrs.version}" ];
+  # Disable tests that require writable filesystem for git worktrees
+  doCheck = false;
+
+  ldflags = [
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
 
   nativeBuildInputs = [
     installShellFiles
@@ -38,8 +51,7 @@ buildGoModule (finalAttrs: {
   versionCheckProgramArg = "version";
 
   meta = {
-    description =
-      "Terminal application for managing multiple AI coding agents in isolated workspaces";
+    description = "Terminal application for managing multiple AI coding agents in isolated workspaces";
     homepage = "https://github.com/smtg-ai/claude-squad";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ benjaminkitt ];
