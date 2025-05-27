From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbd: remove dependency on bash
Date: Tue, 27 May 2025 11:54:46 +0000
Message-ID: <391836.rc2108988576@nixpkgs.nixlore.dev>
In-Reply-To: <391836.patch.2c7218a75b9e@nixpkgs.nixlore.dev>
References: <391836@nixpkgs.nixlore.dev> <391836.patch.2c7218a75b9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391836#discussion_r2108988576
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kb/kbd/package.nix b/pkgs/by-name/kb/kbd/package.nix
> @@ -48,62 +61,97 @@ stdenv.mkDerivation rec {
> [...]
> +        url = "https://github.com/legionus/kbd.git";
> +        rev-prefix = "v";
> +      };
> +
> +      tests = {
> +        inherit (nixosTests) keymap kbd-setfont-decompress kbd-update-search-paths-patch;
> +      };
> +    }

Nit: I'd add these in 2 separate commits.
