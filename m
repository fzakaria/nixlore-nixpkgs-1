From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbd: remove dependency on bash
Date: Fri, 21 Mar 2025 13:36:19 +0000
Message-ID: <391836.rc2007595661@nixpkgs.nixlore.dev>
In-Reply-To: <391836.patch.2c7218a75b9e@nixpkgs.nixlore.dev>
References: <391836@nixpkgs.nixlore.dev> <391836.patch.2c7218a75b9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391836#discussion_r2007595661
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kb/kbd/package.nix b/pkgs/by-name/kb/kbd/package.nix
> @@ -48,62 +58,88 @@ stdenv.mkDerivation rec {
> [...]
> +    ]
> +    ++ lib.optionals (withObsolete) [
> +      # We install shell scripts as well. Due to strictDeps we must be
> +      # explicit with the buildInputs.
> +      bash
> +    ];
> +
> +  disallowedReferences = lib.optionals (!withObsolete && !withCompression) [

This deserves an explanation why !withCompression mean bash is is disallowed.
