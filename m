From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: use pandoc 3.5
Date: Sun, 24 Nov 2024 11:43:45 +0000
Message-ID: <357687.rc1855429402@nixpkgs.nixlore.dev>
In-Reply-To: <357687.patch.5c913007c623@nixpkgs.nixlore.dev>
References: <357687@nixpkgs.nixlore.dev> <357687.patch.5c913007c623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357687#discussion_r1855429402
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pandoc/package.nix b/pkgs/by-name/pa/pandoc/package.nix
> @@ -1,13 +1,14 @@
> -{ stdenv, lib, haskellPackages, haskell, removeReferencesTo, installShellFiles }:
> +{ stdenv, lib, haskellPackages, haskell, removeReferencesTo, installShellFiles, pandoc-cli ? (p: p.pandoc-cli) }:

Nit: I don't like the fact that the `pandoc-cli` arg looks like a package input when it's actually a selector function. I'd make this more obvious by calling it e.g. `selectPandocCLI`.

A brief doc comment would also be nice.
