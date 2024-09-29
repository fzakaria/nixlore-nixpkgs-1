From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gmt: 6.4.0 -> 6.5.0
Date: Sun, 29 Sep 2024 16:48:01 +0000
Message-ID: <340707.rc1780085612@nixpkgs.nixlore.dev>
In-Reply-To: <340707.rc1780080795@nixpkgs.nixlore.dev>
References: <340707@nixpkgs.nixlore.dev> <340707.rc1780080795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340707#discussion_r1780085612
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/gmt/default.nix b/pkgs/applications/gis/gmt/default.nix
> @@ -1,59 +1,98 @@
> [...]
> +   - graphicsmagick for gif output
>  */
>  
> -stdenv.mkDerivation rec {
> +let
> +  # Certainly not an ideal situation, See:
> +  # https://github.com/NixOS/nixpkgs/pull/340707#issuecomment-2361894717
> +  netcdf' = netcdf.override {

> I think you don't need that now, because you've already overriden it in all-packages.

Thanks for catching that. I meant to only override things inside the expression.
