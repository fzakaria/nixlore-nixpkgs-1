From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Take nested env.NIX_CFLAGS_LINK into account when making static binaries
Date: Tue, 06 Aug 2024 21:24:56 +0000
Message-ID: <331964.rc1706130755@nixpkgs.nixlore.dev>
In-Reply-To: <331964.rc1705797192@nixpkgs.nixlore.dev>
References: <331964@nixpkgs.nixlore.dev> <331964.rc1705797192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331964#discussion_r1706130755
X-GitHub-Login: marcusramberg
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

hmm, that does indeed look wrong, I missed that in my review. Haven't actually managed to find anything in nixpkgs that builds statically and hits this case to verify tho.
