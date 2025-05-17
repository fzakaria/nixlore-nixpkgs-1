From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scummvm: fix aarch64-darwin ranlib path
Date: Sat, 17 May 2025 14:19:21 +0000
Message-ID: <407897.rc2094133540@nixpkgs.nixlore.dev>
In-Reply-To: <407897.patch.a0d202cd8dea@nixpkgs.nixlore.dev>
References: <407897@nixpkgs.nixlore.dev> <407897.patch.a0d202cd8dea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407897#discussion_r2094133540
X-GitHub-Login: bengsparks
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

`--replace-fail` would have prevented this 😄 let's add this now
