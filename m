From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] magma: general fixups
Date: Wed, 31 Jan 2024 16:22:12 +0000
Message-ID: <283777.rc1473108301@nixpkgs.nixlore.dev>
In-Reply-To: <283777.rc1472306347@nixpkgs.nixlore.dev>
References: <283777@nixpkgs.nixlore.dev> <283777.rc1472306347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283777#discussion_r1473108301
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
> @@ -129,30 +145,53 @@ stdenv.mkDerivation {
> [...]
> +    # must remove. We do this by shrinking the RPATH to only include the Nix store. The autoPatchelfHook will take care
> +    # of supplying the correct RPATH for needed libraries (like `libtester.so`).
> +    + ''
> +      find "$test" -type f -exec \
> +        patchelf \
> +          --shrink-rpath \
> +          --allowed-rpath-prefixes "$NIX_STORE" \
> +          {} \;

It might, but we have to run it with `--allowed-rpath-prefixes` specifically so it filters out paths which aren’t in the store, and there’s no harm in running it twice.
