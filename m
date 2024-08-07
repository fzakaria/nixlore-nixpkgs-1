From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Take nested env.NIX_CFLAGS_LINK into account when making static binaries
Date: Wed, 07 Aug 2024 06:50:32 +0000
Message-ID: <331964.rc1706473530@nixpkgs.nixlore.dev>
In-Reply-To: <331964.rc1705797192@nixpkgs.nixlore.dev>
References: <331964@nixpkgs.nixlore.dev> <331964.rc1705797192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331964#discussion_r1706473530
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -99,8 +99,12 @@ rec {
> [...]
> -      else (mkDerivationSuper args).overrideAttrs (args: {
> -        NIX_CFLAGS_LINK = toString (args.NIX_CFLAGS_LINK or "") + " -static";
> +      else (mkDerivationSuper args).overrideAttrs (args: if args ? env.NIX_CFLAGS_LINK then {
> +        env = args.env // {
> +          NIX_CFLAGS_LINK = toString args.env.NIX_CFLAGS_LINK + " -static";
> +        };
> +      } else {
> +        NIX_CFLAGS_LINK = toString (args.env.NIX_CFLAGS_LINK or "") + " -static";

https://github.com/NixOS/nixpkgs/pull/332920
