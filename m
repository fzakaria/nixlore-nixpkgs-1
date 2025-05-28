From: "Jennifer Zhou" <jennifer@jezh.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Wed, 28 May 2025 03:50:14 +0000
Message-ID: <411625.patch.fa7a75a14582@nixpkgs.nixlore.dev>
In-Reply-To: <411625@nixpkgs.nixlore.dev>
References: <411625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411625/commits/fa7a75a14582db3a8aa04ee8768b5d86f432a18a
X-GitHub-Login: jennifgcrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: JulesdeCube <41579596+JulesdeCube@users.noreply.github.com>
---
 pkgs/by-name/ne/nebius/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nebius/package.nix b/pkgs/by-name/ne/nebius/package.nix
index 8c96a1007bf5..8e256b9c342a 100644
--- a/pkgs/by-name/ne/nebius/package.nix
+++ b/pkgs/by-name/ne/nebius/package.nix
@@ -10,7 +10,7 @@
   testers,
 }:
 let
-  version = "0.12.64";
+  version = "0.12.167";
 
   sources = {
     x86_64-linux = {
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
       chmod +x -- "$out/bin/nebius"
     ''
     + lib.optionalString withShellCompletions ''
-      for shell in bash zsh; do
+      for shell in bash zsh fish; do
         ''${emulator:+"$emulator"} "$out/bin/nebius" completion $shell >nebius.$shell
         installShellCompletion nebius.$shell
       done
