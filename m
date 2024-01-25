From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angband: add meta.platforms, use finalAttrs pattern
Date: Thu, 25 Jan 2024 12:50:35 +0000
Message-ID: <283592.rc1466325009@nixpkgs.nixlore.dev>
In-Reply-To: <283592.patch.1a48d83d1d52@nixpkgs.nixlore.dev>
References: <283592@nixpkgs.nixlore.dev> <283592.patch.1a48d83d1d52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283592#discussion_r1466325009
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/angband/default.nix b/pkgs/games/angband/default.nix
> @@ -13,25 +13,53 @@ stdenv.mkDerivation rec {
> [...]
>      license = licenses.gpl2;
> +    platforms = platforms.unix;
>    };
> +
> +  # the toolchain on darwin can't build universal binaries
> +  arch = if stdenv.isAarch64
> +         then "arm64"
> +         else "x86_64";

```suggestion
  arch = stdenv.hostPlatform.darwinArch;
```

Or just replace the `arch` with `stdenv.hostPlatform.darwinArch` below and drop this line.
