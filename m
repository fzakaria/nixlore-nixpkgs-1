From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: Add `env` argument
Date: Fri, 11 Jul 2025 21:35:01 +0000
Message-ID: <424368.rc2201916260@nixpkgs.nixlore.dev>
In-Reply-To: <424368.rc2201584038@nixpkgs.nixlore.dev>
References: <424368@nixpkgs.nixlore.dev> <424368.rc2201584038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424368#discussion_r2201916260
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
> @@ -223,6 +223,12 @@ If `null` (which is the default value), the one included in `src` is used.
>  `editedCabalFile`
>  : `sha256` hash of the cabal file identified by `revision` or `null`.
>  
> +`env`
> +: Extra environment variables to set during the build.
> +These will also be set in the [`passthru.env` attribute in the returned
> +derivation](#haskell-development-environments), but will not be set in a
> +[`shellFor`](#haskell-shellFor) that includes this package.

The `passthru.env` is supposed to reflect the build environment as much as possible, so I think it makes sense to set environment variables that are used in the build there as well.

`shellFor` doesn't include environment variables set in the builds, and it's pretty easy to imagine environment variables conflicting between different packages, so I think it makes sense to keep that unchanged (at least for now). It'd also be pretty easy to just do `hsPkgs.shellFor ({ ... } // hsPkgs.my-package.env)` in order to get the environment variables for a particular package into the shell.
