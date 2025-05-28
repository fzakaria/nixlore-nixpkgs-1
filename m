From: "Maxwell Rupp" <gig@gignsky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/28] nufetch-for-nixos-module: fixed to not rely on exterior import
Date: Wed, 28 May 2025 15:48:51 +0000
Message-ID: <411780.patch.0f7f45549d71@nixpkgs.nixlore.dev>
In-Reply-To: <411780@nixpkgs.nixlore.dev>
References: <411780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411780/commits/0f7f45549d71f6c38e4500c6d3e69c9f88a731a4
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this was previously relying on an import from my github repo and has
been changed to apply the patch all within nixpkgs
---
 .../nu/nufetch-for-nixos-module/package.nix   | 26 ++++++-------------
 1 file changed, 8 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/nu/nufetch-for-nixos-module/package.nix b/pkgs/by-name/nu/nufetch-for-nixos-module/package.nix
index 6fc8f3c8db81..88d66ce4acda 100644
--- a/pkgs/by-name/nu/nufetch-for-nixos-module/package.nix
+++ b/pkgs/by-name/nu/nufetch-for-nixos-module/package.nix
@@ -1,28 +1,18 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
   pkgs,
   nixosTests,
 }:
 
-let
-  src = fetchFromGitHub {
-    owner = "gignsky";
-    repo = "nufetch";
-    rev = "main";
-    sha256 = "DVxDyHIrOoSn9p2OVvBw1wqTHkOrU2XNFhTOwgvMK2s=";
-  };
-
-  overlay = import "${src}/nix/overlays/neofetch-patch-nixos-module.nix";
-  patchedPkgs = import pkgs.path {
-    inherit (pkgs) system config;
-    overlays = pkgs.overlays or [ ] ++ [ overlay ];
-  };
-
-  realPkg = import "${src}/default.nix" { pkgs = patchedPkgs; };
-in
-realPkg.overrideAttrs (old: {
+pkgs.neofetch.overrideAttrs (old: {
+  pname = "nufetch-for-nixos-module";
+  patches = (old.patches or [ ]) ++ [ ./patches/neofetch-nixos-module.patch ];
+  postPatch =
+    (old.postPatch or "")
+    + ''
+      echo ">>> neofetch-nixos-module.patch applied"
+    '';
   meta = old.meta // {
     description = "A patched version of neofetch for the nufetch NixOS module";
     homepage = "https://github.com/gignsky/nufetch";
