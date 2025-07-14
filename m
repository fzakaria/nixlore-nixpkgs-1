From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: Add `env` argument
Date: Mon, 14 Jul 2025 18:38:18 +0000
Message-ID: <424368.rc2205573732@nixpkgs.nixlore.dev>
In-Reply-To: <424368.rc2201938109@nixpkgs.nixlore.dev>
References: <424368@nixpkgs.nixlore.dev> <424368.rc2201938109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424368#discussion_r2205573732
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -553,6 +555,20 @@ let
> [...]
>  
> +  env' =
> +    {
> +      LANG = "en_US.UTF-8"; # GHC needs the locale configured during the Haddock phase.
> +    }
> +    // optionalAttrs (stdenv.buildPlatform.libc == "glibc") {
> +      LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive";
> +    }

My concern is not about unification, but about the order of overrides, which *this PR introduces*.

It is like this right now:

```
env =
  ...
  // optionalAttrs (stdenv.buildPlatform.libc == "glibc") {
      LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive";
  }
  // env
  // optionalAttrs (stdenv.buildPlatform.libc == "glibc") {
    LOCALE_ARCHIVE = "${buildPackages.glibcLocales}/lib/locale/locale-archive";
  };
```

But I am saying, you should do this:

```
env =
  ...
  // optionalAttrs (stdenv.buildPlatform.libc == "glibc") {
      LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive";
  }
  // env';

env =
  ...
  // optionalAttrs (stdenv.buildPlatform.libc == "glibc") {
    LOCALE_ARCHIVE = "${buildPackages.glibcLocales}/lib/locale/locale-archive";
  }
  // env';
```

Aka `LOCALE_ARCHIVE` should **not** be part of `env'` - instead it should be applied **before**\* `env'` in both cases.

Or put differently: `env'` should contain code that is shared between both code paths. But `LOCALE_ARCHIVE` is different between both, so should not be part of that.

\* or alternatively consistently *after* it.
