From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixfmt[-rfc-style]: unstable -> 1.0.0
Date: Tue, 15 Jul 2025 21:16:30 +0000
Message-ID: <425068.rc2208698667@nixpkgs.nixlore.dev>
In-Reply-To: <425068.rc2205316498@nixpkgs.nixlore.dev>
References: <425068@nixpkgs.nixlore.dev> <425068.rc2205316498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425068#discussion_r2208698667
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/regenerate-hackage-packages.sh b/maintainers/scripts/haskell/regenerate-hackage-packages.sh
> @@ -1,5 +1,5 @@
>  #! /usr/bin/env nix-shell
> -#! nix-shell -i bash -p coreutils haskellPackages.cabal2nix-unstable git nixfmt-rfc-style -I nixpkgs=.
> +#! nix-shell -i bash -p coreutils haskellPackages.cabal2nix-unstable git nixfmt -I nixpkgs=.

Alright I now removed all `nixfmt-rfc-style`'s from update script shebangs: https://github.com/NixOS/nixpkgs/pull/425068/commits/a423175f837a81be643cc660a4769d4386f53fcc

Furthermore, I updated `maintainers/scripts/update.nix` to run the `updateScript` in a development shell, which most notably should ensure that the regular automated updates don't break, because it uses that script as well: https://github.com/nix-community/nixpkgs-update/blob/f148a5d315eaf7c6985a50a05d94629022ac4812/src/Nix.hs#L290

https://github.com/NixOS/nixpkgs/pull/425068/commits/45ae92f932c542775664f86230e0d85c123a950a
