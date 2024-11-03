From: "Steven Keuchel" <steven.keuchel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-lfs: fix cross compilation
Date: Sun, 03 Nov 2024 16:54:21 +0000
Message-ID: <353430.patch.03401f020031@nixpkgs.nixlore.dev>
In-Reply-To: <353430@nixpkgs.nixlore.dev>
References: <353430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353430/commits/03401f0200310afa450cd26efebe5891049972b6
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hides the `installShellCompletion` behind a `stdenv.buildPlatform.canExecute stdenv.hostPlatform` guard.
cf https://github.com/NixOS/nixpkgs/issues/308283
---
 pkgs/applications/version-management/git-lfs/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-lfs/default.nix b/pkgs/applications/version-management/git-lfs/default.nix
index f53586e75705..8021e165e6c6 100644
--- a/pkgs/applications/version-management/git-lfs/default.nix
+++ b/pkgs/applications/version-management/git-lfs/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub, asciidoctor, installShellFiles, git, testers, git-lfs }:
+{ lib, buildGoModule, fetchFromGitHub, asciidoctor, installShellFiles, git, testers, git-lfs, stdenv }:
 
 buildGoModule rec {
   pname = "git-lfs";
@@ -39,6 +39,7 @@ buildGoModule rec {
 
   postInstall = ''
     installManPage man/man*/*
+  '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd git-lfs \
       --bash <($out/bin/git-lfs completion bash) \
       --fish <($out/bin/git-lfs completion fish) \
