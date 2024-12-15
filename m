From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add newdawn pkgs
Date: Sun, 15 Dec 2024 13:15:15 +0000
Message-ID: <364975.rc1885701297@nixpkgs.nixlore.dev>
In-Reply-To: <364975.rc1885068670@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev> <364975.rc1885068670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975#discussion_r1885701297
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/ascii-weather/package.nix b/pkgs/by-name/as/ascii-weather/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    owner = "NewDawn0";
> +    repo = "asciiWeather";
> +    rev = "70bf111647d064c3fcd0fe672b9fa697f4d060e4";
> +    hash = "sha256-Dcosx6iEnvFCMrmUS7gSLg8re5zl1BXWX/Nu6hr4Pgw=";
> +  };
> +  buildInputs = [
> +    gcc
> +    gnumake

Ah, stdenv uses clang by default on Darwin. Use gccStdenv if you specifically need gcc

(Though, in 99% of cases you don't need it. Just respect whatever $CC is set to during compilation.)
