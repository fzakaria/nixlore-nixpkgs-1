From: "Lucius Hu" <lebensterben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lunarvim: pinning neovim to 0.9.2 for compatibility
Date: Mon, 27 May 2024 20:37:07 +0000
Message-ID: <315186.patch.c32d0c2cac11@nixpkgs.nixlore.dev>
In-Reply-To: <315186@nixpkgs.nixlore.dev>
References: <315186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315186/commits/c32d0c2cac111de6cf8b406f517fabbf060171e1
X-GitHub-Login: lebensterben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit fixes the dependency package `neovim` to `0.9.2`.

Though `lunarvim` version `1.4.0` supports `neovim` `v0.9.0+` as said in
its [documentation], it turns out that only `v0.9.0` and `v0.9.2` could
wrong properly without error.

[documentation]: <https://www.lunarvim.org/docs/installation#prerequisites>
---
 pkgs/by-name/lu/lunarvim/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/lu/lunarvim/package.nix b/pkgs/by-name/lu/lunarvim/package.nix
index 6050010bdbb5..45f2c2f534ef 100644
--- a/pkgs/by-name/lu/lunarvim/package.nix
+++ b/pkgs/by-name/lu/lunarvim/package.nix
@@ -7,12 +7,10 @@
 , fd
 , fzf
 , git
-, gnumake
-, gnused
+, gnumake , gnused
 , gnutar
 , gzip
 , lua-language-server
-, neovim
 , nodejs
 , nodePackages
 , ripgrep
@@ -24,6 +22,13 @@
 , globalConfig ? ""
 }:
 
+let
+  pkgs = import (builtins.fetchTarball {
+    # has neovim 0.9.2
+    url = "https://github.com/NixOS/nixpkgs/archive/9957cd48326fe8dbd52fdc50dd2502307f188b0d.tar.gz";
+  }) {};
+  neovim-pinned = pkgs.neovim;
+in
 stdenv.mkDerivation (finalAttrs: {
   inherit nvimAlias viAlias vimAlias globalConfig;
 
@@ -53,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     gnutar
     gzip
     lua-language-server
-    neovim
+    neovim-pinned
     nodejs
     nodePackages.neovim
     ripgrep
@@ -86,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace CONFIG_DIR_VAR \$HOME/.config/lvim \
       --replace CACHE_DIR_VAR \$HOME/.cache/lvim \
       --replace BASE_DIR_VAR $out/share/lvim \
-      --replace nvim ${neovim}/bin/nvim
+      --replace nvim ${neovim-pinned}/bin/nvim
 
     # Allow language servers to be overridden by appending instead of prepending
     # the mason.nvim path.
