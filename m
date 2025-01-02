From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] z3: 4.8.17 -> 4.13.4; z3_4_12: 4.12.5 -> 4.12.6
Date: Thu, 02 Jan 2025 20:30:10 +0000
Message-ID: <327052.rc1901237158@nixpkgs.nixlore.dev>
In-Reply-To: <327052.patch.3af07aa4d35d@nixpkgs.nixlore.dev>
References: <327052@nixpkgs.nixlore.dev> <327052.patch.3af07aa4d35d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327052#discussion_r1901237158
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1186,6 +1186,20 @@ self: super: {
> [...]
>    }) super.cryptol;
>  
> +  inherit (
> +    let
> +      fixZ3 = z3: overrideCabal (drv: {
> +        preBuild = drv.preBuild or "" + ''
> +          # These constants were removed in z3 4.11.
> +          export NIX_CFLAGS_COMPILE="-DZ3_bool=bool -DZ3_TRUE=true -DZ3_FALSE=false"

It's better to use e.g. `appendConfigureFlag` and pass this via Cabal and GHC:

```nix
appendConfigureFlags [ "--ghc-option=-optc=-DZ3_bool=bool" "--ghc-option=-optc=…" … ]
```

https://downloads.haskell.org/ghc/9.10.1/docs/users_guide/phases.html?highlight=optc#ghc-flag--optc%20%E2%9F%A8option%E2%9F%A9
