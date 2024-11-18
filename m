From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuzzel: support building with librsvg backend
Date: Mon, 18 Nov 2024 20:59:24 +0000
Message-ID: <356621.rc1847269119@nixpkgs.nixlore.dev>
In-Reply-To: <356621.rc1845637517@nixpkgs.nixlore.dev>
References: <356621@nixpkgs.nixlore.dev> <356621.rc1845637517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356621#discussion_r1847269119
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/fuzzel/package.nix b/pkgs/by-name/fu/fuzzel/package.nix
> @@ -54,14 +56,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    mesonBuildType = "release";
>  
> -  mesonFlags = [
> -    "-Denable-cairo=${if enableCairo then "enabled" else "disabled"}"
> -    "-Dpng-backend=${if pngSupport then "libpng" else "none"}"
> -    "-Dsvg-backend=${if svgSupport then "nanosvg" else "none"}"
> +  mesonFlags = with lib; [
> +    (mesonOption "enable-cairo" (if enableCairo then "enabled" else "disabled"))

Ok
