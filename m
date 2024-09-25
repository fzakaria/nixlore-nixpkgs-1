From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve comments on `haskellPackages` for static builds
Date: Wed, 25 Sep 2024 18:24:34 +0000
Message-ID: <320086.rc1775756552@nixpkgs.nixlore.dev>
In-Reply-To: <320086.patch.b7e5a1c92bd4@nixpkgs.nixlore.dev>
References: <320086@nixpkgs.nixlore.dev> <320086.patch.b7e5a1c92bd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320086#discussion_r1775756552
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15877,9 +15877,21 @@ with pkgs;
> [...]
>  
>    haskellPackages = dontRecurseIntoAttrs
> -    # Prefer native-bignum to avoid linking issues with gmp
> -    # GHC 9.6 rts can't be built statically with hadrian, so we need to use 9.4
> -    # until 9.8 is ready
> +    # Prefer `native-bignum` to avoid license issues with `gmp` (which is LGPL).
> +    # Technically we could use gmp because I think Nix fulfills the requirements
> +    # that it needs to be possible to relink the resulting binary with a changed `gmp`.

```suggestion
    # Prefer `native-bignum` to avoid license issues with `gmp` (which is LGPL).
    # Technically we could use gmp because Nix likely fulfills the requirements
    # that it needs to be possible to relink the resulting binary with a changed `gmp`.
```
