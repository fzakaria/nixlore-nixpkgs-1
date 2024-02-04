From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules: Pass -split-sections when cross-compiling
Date: Sun, 04 Feb 2024 16:31:03 +0000
Message-ID: <286317.rc1477365247@nixpkgs.nixlore.dev>
In-Reply-To: <286317.patch.c08216e896ee@nixpkgs.nixlore.dev>
References: <286317@nixpkgs.nixlore.dev> <286317.patch.c08216e896ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286317#discussion_r1477365247
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -245,8 +245,7 @@ let
> [...]
>      "--enable-library-vanilla"  # TODO: Should this be configurable?
>      (enableFeature enableLibraryForGhci "library-for-ghci")
> -  ] ++ optionals (enableDeadCodeElimination && (lib.versionOlder "8.0.1" ghc.version)) [
> -     "--ghc-option=-split-sections"
> +    (enableFeature enableDeadCodeElimination "split-sections")
>    ] ++ optionals dontStrip [
>      "--disable-library-stripping"
>      "--disable-executable-stripping"

The change makes me wonder whether using `enableFeature` would be ok for the stripping part here, too?

```suggestion
    (enableFeature !dontStrip "library-stripping")
    (enableFeature !dontStrip "executable-stripping")
```

This would pass `--enable-xxx-stripping` explicitly. Both seem to default to true, although this is not 100% clear from the [docs for library-stripping](https://cabal.readthedocs.io/en/3.10/cabal-project.html#cfg-field-library-stripping).
