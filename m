From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: Add `env` argument
Date: Fri, 11 Jul 2025 21:40:21 +0000
Message-ID: <424368.rc2201928133@nixpkgs.nixlore.dev>
In-Reply-To: <424368.rc2201584038@nixpkgs.nixlore.dev>
References: <424368@nixpkgs.nixlore.dev> <424368.rc2201584038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424368#discussion_r2201928133
X-GitHub-Login: wolfgangwalther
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

So haskell packages have a derivation at `.env` normally:

```
nix-repl> haskellPackages.hello.env
«derivation /nix/store/snj8yv3q5wp6kh00927mg71w56pi8sjq-ghc-shell-for-hello-1.0.0.2.drv»
```

By adding a `passthru.env` this is overriden. I don't think this will fly.
