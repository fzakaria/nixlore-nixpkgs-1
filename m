From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.tailwind: enhance override to provide `tailwind` binary
Date: Sun, 09 Feb 2025 14:11:53 +0000
Message-ID: <380641.patch.ec820a8d452a@nixpkgs.nixlore.dev>
In-Reply-To: <380641@nixpkgs.nixlore.dev>
References: <380641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380641/commits/ec820a8d452a8b8e0e52a998cf4fbfbfb611e998
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts to previous use of `tailwind` wrapper before 50f5683d8c8534c2f125f76b5ba6d4fa22ad4fc6 removed it.

Since we already had an override, this makes it a little chunkier to maintain compatibility.
---
 pkgs/development/haskell-modules/configuration-nix.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index f2415d204dbe..c0ff75b80800 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1426,6 +1426,16 @@ self: super: builtins.intersectAttrs super {
           pkgs.nodePackages."@tailwindcss/line-clamp"
           pkgs.nodePackages."@tailwindcss/typography"
         ];
+        # Added a shim for the `tailwindcss` CLI entry point
+        nativeBuildInputs = (oa.nativeBuildInputs or []) ++ [ pkgs.buildPackages.makeBinaryWrapper ];
+        postInstall = (oa.postInstall or "") + ''
+          nodePath=""
+          for p in "$out" "${pkgs.nodePackages.postcss}" $plugins; do
+            nodePath="$nodePath''${nodePath:+:}$p/lib/node_modules"
+          done
+          makeWrapper "$out/bin/tailwindcss" "$out/bin/tailwind" --prefix NODE_PATH : "$nodePath"
+          unset nodePath
+        '';
       })) super.tailwind;
 
   emanote = addBuildDepend pkgs.stork super.emanote;
