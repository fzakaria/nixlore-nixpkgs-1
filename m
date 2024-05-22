From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CoinMP: backport build fixes for musl-libc
Date: Wed, 22 May 2024 12:55:31 +0000
Message-ID: <313603.rc1609902661@nixpkgs.nixlore.dev>
In-Reply-To: <313603.patch.79d3c9abd29f@nixpkgs.nixlore.dev>
References: <313603@nixpkgs.nixlore.dev> <313603.patch.79d3c9abd29f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313603#discussion_r1609902661
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/CoinMP/default.nix b/pkgs/development/libraries/CoinMP/default.nix
> @@ -9,6 +9,18 @@ stdenv.mkDerivation rec {
> [...]
> +  patches = [
> +    # backport build fixes for pkgsMusl.CoinMP
> +    # https://github.com/coin-or/Clp/commit/b637e1d633425ae21ec041bf7f9e06f56b741de0
> +    ./0001-change-more-reinterpret_cast-from-NULL-to-C-cast-see.patch
> +    # https://github.com/coin-or/Clp/commit/e749fe6b11a90006d744af2ca2691220862e3a59
> +    ./0002-change-reinterpret_cast-of-NULL-to-C-style-case-fixe.patch
> +    # https://github.com/coin-or/Cgl/commit/57d8c71cd50dc27a89eaeb4672499bca55f1fd72
> +    ./0001-use-static_cast-for-static-cast-see-53.patch

This one can be `fetchpatch`ed:

```nix
fetchpatch {
  url = "https://github.com/coin-or/Cgl/commit/57d8c71cd50dc27a89eaeb4672499bca55f1fd72.patch";
  extraPrefix = "Cgl/";
  stripLen = 1;
  hash = "sha256-NdwXpIL1w6kHVfhBFscTlpriQOfUXx860/4x7pK+698=";
}
```
