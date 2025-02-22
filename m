From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] limine: unpin llvmPackages
Date: Sat, 22 Feb 2025 16:06:29 +0000
Message-ID: <384280.patch.99ac9d9bec8e@nixpkgs.nixlore.dev>
In-Reply-To: <384280@nixpkgs.nixlore.dev>
References: <384280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384280/commits/99ac9d9bec8e1aa586c4df8375c3c1f4754aa068
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the default version is now enough for crosscompiling to all supported archs
---
 pkgs/by-name/li/limine/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index a8fa1403f3de..0d50b75cb411 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -2,7 +2,7 @@
 {
   fetchurl,
   lib,
-  llvmPackages_18,
+  llvmPackages,
   mtools,
   nasm,
   # The following options map to configure flags.
@@ -15,7 +15,6 @@
 }:
 
 let
-  llvmPackages = llvmPackages_18;
   stdenv = llvmPackages.stdenv;
 
   version = "8.7.0";
