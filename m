From: "Benedikt Rips" <benedikt.rips@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goto: remove updateScript
Date: Wed, 14 May 2025 07:50:43 +0000
Message-ID: <406964.patch.1f0ade48d9d1@nixpkgs.nixlore.dev>
In-Reply-To: <406964@nixpkgs.nixlore.dev>
References: <406964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406964/commits/1f0ade48d9d10c309f6bdde66258388b134e7f3f
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, it does not work as expected since the goto 2.1.0 release is
not tagged.
---
 pkgs/by-name/go/goto/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/go/goto/package.nix b/pkgs/by-name/go/goto/package.nix
index 3a36d160a2cc..3d3a1861bc97 100644
--- a/pkgs/by-name/go/goto/package.nix
+++ b/pkgs/by-name/go/goto/package.nix
@@ -2,7 +2,6 @@
   fetchFromGitHub,
   gawk,
   lib,
-  nix-update-script,
   runCommand,
   stdenvNoCC,
   writableTmpDirAsHomeHook,
@@ -48,10 +47,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         touch $out
       '';
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version=branch" ];
-  };
-
   meta = {
     description = "Alias and navigate to directories with tab completion";
     homepage = "https://github.com/iridakos/goto";
