From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] z3: 4.8.17 -> 4.13.4; z3_4_12: 4.12.5 -> 4.12.6
Date: Thu, 02 Jan 2025 20:56:16 +0000
Message-ID: <327052.rc1901254078@nixpkgs.nixlore.dev>
In-Reply-To: <327052.rc1901237158@nixpkgs.nixlore.dev>
References: <327052@nixpkgs.nixlore.dev> <327052.rc1901237158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327052#discussion_r1901254078
X-GitHub-Login: numinit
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

I've tried this:

```nix
  inherit (
    let
      fixZ3 = appendConfigureFlags [
        "--ghc-option=-DZ3_bool=bool"
        "--ghc-option=-DZ3_TRUE=true"
        "--ghc-option=-DZ3_FALSE=false"
      ];
    in {
      hz3 = fixZ3 super.hz3;
      z3 = fixZ3 super.z3;
    }
  ) hz3 z3;
```

(c.f. https://downloads.haskell.org/ghc/9.6.6/docs/users_guide/phases.html)

Whether it's `--ghc-option=-DZ3_bool=bool` or `--ghc-option=-optc=-DZ3_bool=bool` or `--ghc-option=-optc-DZ3_bool=bool` or `--ghc-option=-optP-DZ3_bool=bool` with `--ghc-option=-cpp` I can't get it to build :-(
