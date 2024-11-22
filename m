From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: use pandoc 3.5
Date: Fri, 22 Nov 2024 14:08:11 +0000
Message-ID: <357687.rc1853970962@nixpkgs.nixlore.dev>
In-Reply-To: <357687.rc1853628572@nixpkgs.nixlore.dev>
References: <357687@nixpkgs.nixlore.dev> <357687.rc1853628572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357687#discussion_r1853970962
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pandoc/package.nix b/pkgs/by-name/pa/pandoc/package.nix
> @@ -1,8 +1,8 @@
> -{ stdenv, lib, haskellPackages, haskell, removeReferencesTo, installShellFiles }:
> +{ stdenv, lib, haskellPackages, haskell, removeReferencesTo, installShellFiles, pandoc-cli ? haskellPackages.pandoc-cli }:

In other words, we can't be confident that the input `haskellPackages` and `haskellPackages.pandoc-cli` are in sync so we should pass in a single `haskellPackages` and pull from that?

Would this work?

```patch
diff --git a/pkgs/by-name/pa/pandoc/package.nix b/pkgs/by-name/pa/pandoc/package.nix
index b956ee51bb02..b1bdd88f2b37 100644
--- a/pkgs/by-name/pa/pandoc/package.nix
+++ b/pkgs/by-name/pa/pandoc/package.nix
@@ -1,7 +1,8 @@
-{ stdenv, lib, haskellPackages, haskell, removeReferencesTo, installShellFiles, pandoc-cli ? haskellPackages.pandoc-cli }:
+{ stdenv, lib, haskellPackages, haskell, removeReferencesTo, installShellFiles, pandocVersion ? "pandoc-cli" }:

 let
   # Since pandoc 3.0 the pandoc binary resides in the pandoc-cli package.
+  pandoc-cli = lib.getAttr pandocVersion haskellPackages;
   static = haskell.lib.compose.justStaticExecutables pandoc-cli;
```
