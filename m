From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] julia.withPackages: Darwin support
Date: Mon, 02 Dec 2024 19:13:15 +0000
Message-ID: <360353.rc1866470491@nixpkgs.nixlore.dev>
In-Reply-To: <360353.rc1864268666@nixpkgs.nixlore.dev>
References: <360353@nixpkgs.nixlore.dev> <360353.rc1864268666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360353#discussion_r1866470491
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/julia-modules/default.nix b/pkgs/development/julia-modules/default.nix
> @@ -134,11 +134,16 @@ let
> [...]
>        "$out"
>    '';
>  
>    # Import the artifacts Nix to build Overrides.toml (IFD)
> -  artifacts = import artifactsNix { inherit lib fetchurl pkgs glibc stdenv; };
> +  artifacts = import artifactsNix ({
> +    inherit lib fetchurl pkgs stdenv;
> +  } // lib.optionalAttrs (!stdenv.targetPlatform.isDarwin) {

Fair enough, we only support linux with glibc anyway.
