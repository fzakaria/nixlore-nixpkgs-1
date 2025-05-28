From: "Maxwell Rupp" <gignsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/28] nufetch-for-nixos-module: followed suggestion to remove postPatch debug line
Date: Wed, 28 May 2025 15:48:57 +0000
Message-ID: <411780.patch.cf1cf858dfe8@nixpkgs.nixlore.dev>
In-Reply-To: <411780@nixpkgs.nixlore.dev>
References: <411780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411780/commits/cf1cf858dfe8559499f57d11333cf40921d078cf
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leah Amelia Chen <github@acc.pluie.me>
---
 pkgs/by-name/nu/nufetch-for-nixos-module/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/nu/nufetch-for-nixos-module/package.nix b/pkgs/by-name/nu/nufetch-for-nixos-module/package.nix
index 88d66ce4acda..5d2ac60f17a4 100644
--- a/pkgs/by-name/nu/nufetch-for-nixos-module/package.nix
+++ b/pkgs/by-name/nu/nufetch-for-nixos-module/package.nix
@@ -8,11 +8,6 @@
 pkgs.neofetch.overrideAttrs (old: {
   pname = "nufetch-for-nixos-module";
   patches = (old.patches or [ ]) ++ [ ./patches/neofetch-nixos-module.patch ];
-  postPatch =
-    (old.postPatch or "")
-    + ''
-      echo ">>> neofetch-nixos-module.patch applied"
-    '';
   meta = old.meta // {
     description = "A patched version of neofetch for the nufetch NixOS module";
     homepage = "https://github.com/gignsky/nufetch";
