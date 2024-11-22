From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: use pandoc 3.5
Date: Fri, 22 Nov 2024 16:59:28 +0000
Message-ID: <357687.rc1854292249@nixpkgs.nixlore.dev>
In-Reply-To: <357687.rc1853628572@nixpkgs.nixlore.dev>
References: <357687@nixpkgs.nixlore.dev> <357687.rc1853628572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357687#discussion_r1854292249
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pandoc/package.nix b/pkgs/by-name/pa/pandoc/package.nix
> @@ -1,8 +1,8 @@
> -{ stdenv, lib, haskellPackages, haskell, removeReferencesTo, installShellFiles }:
> +{ stdenv, lib, haskellPackages, haskell, removeReferencesTo, installShellFiles, pandoc-cli ? haskellPackages.pandoc-cli }:

Very stringly. I'd go with (p: p.pandoc-cli) as default argument.

Or simply override the haskellPackages set to have the right pandoc-cli when passing in. I think I'd favor that.
