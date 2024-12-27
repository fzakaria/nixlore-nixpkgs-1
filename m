From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gltron: fix cross build
Date: Fri, 27 Dec 2024 08:26:03 +0000
Message-ID: <367717.rc1898355250@nixpkgs.nixlore.dev>
In-Reply-To: <367717.rc1898164926@nixpkgs.nixlore.dev>
References: <367717@nixpkgs.nixlore.dev> <367717.rc1898164926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367717#discussion_r1898355250
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/gltron/package.nix b/pkgs/by-name/gl/gltron/package.nix
> @@ -39,6 +39,12 @@ stdenv.mkDerivation rec {
>    # The build fails, unless we disable the default -Wall -Werror
>    configureFlags = [ "--disable-warn" ];
>  
> +  makeFlags = [ "AR=${stdenv.cc.targetPrefix}ar" ];
> +
> +  nativeBuildInputs = [
> +    SDL # sdl-config

I'm fairly certain I checked that this change works (after applying the other PR), but I will check again.
