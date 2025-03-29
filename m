From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xtensor: Fix darwin build with clang
Date: Sat, 29 Mar 2025 09:50:54 +0000
Message-ID: <393992.rc2019764727@nixpkgs.nixlore.dev>
In-Reply-To: <393992.rc2018816924@nixpkgs.nixlore.dev>
References: <393992@nixpkgs.nixlore.dev> <393992.rc2018816924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393992#discussion_r2019764727
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xt/xtensor/package.nix b/pkgs/by-name/xt/xtensor/package.nix
> @@ -22,6 +22,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # See https://github.com/xtensor-stack/xtensor/pull/2821
> +  patches =
> +    if stdenv.isDarwin then
> +      [
> +        ./0001-Fix-clang-build-errors-on-darwin.patch
> +      ]
> +    else
> +      [ ];

Thanks! Applied.
