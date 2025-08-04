From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openmw: 0.48.0 -> 0.49.0
Date: Mon, 04 Aug 2025 07:43:45 +0000
Message-ID: <422562.rc2250678245@nixpkgs.nixlore.dev>
In-Reply-To: <422562.patch.a58b98e968e4@nixpkgs.nixlore.dev>
References: <422562@nixpkgs.nixlore.dev> <422562.patch.a58b98e968e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422562#discussion_r2250678245
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openmw/default.nix b/pkgs/games/openmw/default.nix
> @@ -99,35 +103,34 @@ stdenv.mkDerivation rec {
> [...]
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [
>        abbradar
>        marius851000
> +      sigmasquadron
>      ];
> -    platforms = platforms.linux ++ platforms.darwin;
> +    platforms = with lib.platforms; (linux ++ darwin);

`lib.platforms.unix` should do the trick.
