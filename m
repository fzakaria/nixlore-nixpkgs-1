From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos-rebuild: import absolute path
Date: Thu, 26 Dec 2024 15:43:11 +0000
Message-ID: <368364.patch.b9712c952992@nixpkgs.nixlore.dev>
In-Reply-To: <368364@nixpkgs.nixlore.dev>
References: <368364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368364/commits/b9712c9529925e1837abedb0593d2ff8eb320bc9
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes nixpkgs-vet warning

https://github.com/NixOS/nixpkgs/pull/368364#discussion_r1898147344
---
 pkgs/by-name/ni/nixos-rebuild/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild/package.nix b/pkgs/by-name/ni/nixos-rebuild/package.nix
index 8e8f7f44b103..8e229c9af810 100644
--- a/pkgs/by-name/ni/nixos-rebuild/package.nix
+++ b/pkgs/by-name/ni/nixos-rebuild/package.nix
@@ -10,12 +10,13 @@
   nix,
   lib,
   nixosTests,
+  path,
   installShellFiles,
   binlore,
   nixos-rebuild,
 }:
 let
-  fallback = import ./../../../../nixos/modules/installer/tools/nix-fallback-paths.nix;
+  fallback = import "${toString path}/nixos/modules/installer/tools/nix-fallback-paths.nix";
 in
 substitute {
   name = "nixos-rebuild";
