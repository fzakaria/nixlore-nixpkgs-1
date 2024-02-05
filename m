From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules: Pass -split-sections when cross-compiling
Date: Mon, 05 Feb 2024 14:03:17 +0000
Message-ID: <286317.rc1478306027@nixpkgs.nixlore.dev>
In-Reply-To: <286317.rc1477365247@nixpkgs.nixlore.dev>
References: <286317@nixpkgs.nixlore.dev> <286317.rc1477365247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286317#discussion_r1478306027
X-GitHub-Login: sternenseemann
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

Good question. We could also merge all of this into `staging` immediately and wait for it to propagate back to us via `staging-next` and `master`. Otherwise I'd say bundle everything in a single PR targeting `haskell-updates`.
