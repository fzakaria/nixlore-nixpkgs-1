From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scummvm: fix aarch64-darwin ranlib path
Date: Sat, 17 May 2025 14:26:14 +0000
Message-ID: <407897.rc2094136945@nixpkgs.nixlore.dev>
In-Reply-To: <407897.rc2094133540@nixpkgs.nixlore.dev>
References: <407897@nixpkgs.nixlore.dev> <407897.rc2094133540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407897#discussion_r2094136945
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

It looks like this wasn't `--replace-fail` before because only one of these strings is included at any time (as the `config.mk` file is generated), but we can simply make the substitution conditional on the full platform string to patch one or the other.
