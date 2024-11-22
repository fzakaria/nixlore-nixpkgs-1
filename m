From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: use pandoc 3.5
Date: Fri, 22 Nov 2024 09:40:09 +0000
Message-ID: <357687.rc1853628572@nixpkgs.nixlore.dev>
In-Reply-To: <357687.patch.5c913007c623@nixpkgs.nixlore.dev>
References: <357687@nixpkgs.nixlore.dev> <357687.patch.5c913007c623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357687#discussion_r1853628572
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pandoc/package.nix b/pkgs/by-name/pa/pandoc/package.nix
> @@ -1,8 +1,8 @@
> -{ stdenv, lib, haskellPackages, haskell, removeReferencesTo, installShellFiles }:
> +{ stdenv, lib, haskellPackages, haskell, removeReferencesTo, installShellFiles, pandoc-cli ? haskellPackages.pandoc-cli }:

This is bad since it requires for the caller to make sure `haskellPackages` are in sync.

We either need to pass in a picker function or move this out of by-name and use `haskellPackages.callPackage`.
