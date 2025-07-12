From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: Add `env` argument
Date: Sat, 12 Jul 2025 00:18:30 +0000
Message-ID: <424368.rc2202154641@nixpkgs.nixlore.dev>
In-Reply-To: <424368.rc2201584038@nixpkgs.nixlore.dev>
References: <424368@nixpkgs.nixlore.dev> <424368.rc2201584038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424368#discussion_r2202154641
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

Ahh, yeah. And actually, you can't pass `passthru.env` to override that attribute either. The whole thing is pretty clumsy...
