From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dune3d: unpin LLVM17
Date: Tue, 07 Jan 2025 11:09:59 +0000
Message-ID: <371756.patch.49230eb16117@nixpkgs.nixlore.dev>
In-Reply-To: <371756@nixpkgs.nixlore.dev>
References: <371756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371756/commits/49230eb16117ac6357ff3f63669034b3ca9b5279
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pin added in 893a4feeb5749f2072a6ec58ccfe722cd49f7458 when default LLVM
was 16. Now default is 19 remove the pin.
---
 pkgs/by-name/du/dune3d/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/du/dune3d/package.nix b/pkgs/by-name/du/dune3d/package.nix
index bf5c4a64dacb..db8f7de1b0f1 100644
--- a/pkgs/by-name/du/dune3d/package.nix
+++ b/pkgs/by-name/du/dune3d/package.nix
@@ -13,7 +13,6 @@
   libspnav,
   libuuid,
   libxml2,
-  llvmPackages_17,
   meson,
   ninja,
   opencascade-occt_7_6,
@@ -24,10 +23,9 @@
 }:
 
 let
-  stdenv' = if stdenv.hostPlatform.isDarwin then llvmPackages_17.stdenv else stdenv;
   opencascade-occt = opencascade-occt_7_6;
 in
-stdenv'.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "dune3d";
   version = "1.2.0";
 
