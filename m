From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scummvm: fix aarch64-darwin ranlib path
Date: Sat, 17 May 2025 14:32:55 +0000
Message-ID: <407897.rc2094138312@nixpkgs.nixlore.dev>
In-Reply-To: <407897.rc2094133540@nixpkgs.nixlore.dev>
References: <407897@nixpkgs.nixlore.dev> <407897.rc2094133540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407897#discussion_r2094138312
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/scummvm/default.nix b/pkgs/games/scummvm/default.nix
> @@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
>      + lib.optionalString stdenv.hostPlatform.isDarwin ''
>        substituteInPlace config.mk \
>          --replace x86_64-apple-darwin-ranlib ${cctools}/bin/ranlib \
> -        --replace aarch64-apple-darwin-ranlib ${cctools}/bin/ranlib
> +        --replace arm64-apple-darwin-ranlib ${cctools}/bin/ranlib

Oh actually this wasn't broken by upstream but by https://github.com/NixOS/nixpkgs/pull/393213 so the _real_ solution would be to use `stdenv.hostPlatform.config` for the substitution.
