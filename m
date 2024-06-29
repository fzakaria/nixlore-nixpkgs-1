From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: Enable `separateDebugInfo` for all ELF platforms
Date: Sat, 29 Jun 2024 15:53:52 +0000
Message-ID: <323405.patch.c6227ca05e26@nixpkgs.nixlore.dev>
In-Reply-To: <323405@nixpkgs.nixlore.dev>
References: <323405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323405/commits/c6227ca05e2663a68794e3fc6ac38fc6ed59c8b2
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Making it Linux-only is overlay restrictive.
---
 pkgs/stdenv/generic/make-derivation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index af68bf890ed2..e413f38ce4f9 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -246,7 +246,7 @@ let
   doCheck' = doCheck && stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   doInstallCheck' = doInstallCheck && stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
-  separateDebugInfo' = separateDebugInfo && stdenv.hostPlatform.isLinux;
+  separateDebugInfo' = separateDebugInfo && stdenv.hostPlatform.isElf;
   outputs' = outputs ++ optional separateDebugInfo' "debug";
 
   noNonNativeDeps = builtins.length (depsBuildTarget ++ depsBuildTargetPropagated
