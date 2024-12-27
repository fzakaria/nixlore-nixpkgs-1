From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gltron: fix cross build
Date: Fri, 27 Dec 2024 09:31:00 +0000
Message-ID: <367717.rc1898393294@nixpkgs.nixlore.dev>
In-Reply-To: <367717.rc1898164926@nixpkgs.nixlore.dev>
References: <367717@nixpkgs.nixlore.dev> <367717.rc1898164926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367717#discussion_r1898393294
X-GitHub-Login: uninsane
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

it might still work, same way having a native dependency in `buildInputs` sometimes still works, or how a header-only library placed in `nativeBuildInputs` sometimes still works. but as in those cases, it's fragile: it only works so long as the `sdl-config --cflags` never outputs any target-specific flags, for example -- a thing we can't generally guarantee.
