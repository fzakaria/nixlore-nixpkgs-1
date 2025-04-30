From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_5: fix update script
Date: Wed, 30 Apr 2025 14:46:56 +0000
Message-ID: <403032.c2842240193@nixpkgs.nixlore.dev>
In-Reply-To: <403032@nixpkgs.nixlore.dev>
References: <403032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403032#issuecomment-2842240193
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the fix. I don't quite understand why it has broken, [as retrieving the vendor hash is still documented](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/go.section.md#vendorhash-var-go-vendorhash) the old way.
> 
> To be fair, when grepping around in master, `etcd_3_5` seems to be the only package which updates this way.
> 
> The logs state:
> 
> ```
>  error: attribute 'rev' missing
>        at pkgs/by-name/ni/ninja/package.nix:20:34:
>            19|   pname = "ninja";
>            20|   version = lib.removePrefix "v" finalAttrs.src.rev;
>              |                                  ^
> ```
> 
> So shouldn't ninja be fixed here instead? The following patch also fixes the update script:
> fix-ninja-finalAttrs-src-rev.patch
> 
> ```diff
> diff --git c/pkgs/by-name/ni/ninja/package.nix i/pkgs/by-name/ni/ninja/package.nix
> index d776c546f1e4..fe89a9c1e670 100644
> --- c/pkgs/by-name/ni/ninja/package.nix
> +++ i/pkgs/by-name/ni/ninja/package.nix
> @@ -17,26 +17,25 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "ninja";
> -  version = lib.removePrefix "v" finalAttrs.src.rev;
> -
> -  src =
> +  version =
>      {
> -      # TODO: Remove Ninja 1.11 as soon as possible.
> -      "1.11" = fetchFromGitHub {
> -        owner = "ninja-build";
> -        repo = "ninja";
> -        rev = "v1.11.1";
> -        hash = "sha256-LvV/Fi2ARXBkfyA1paCRmLUwCh/rTyz+tGMg2/qEepI=";
> -      };
> -
> -      latest = fetchFromGitHub {
> -        owner = "ninja-build";
> -        repo = "ninja";
> -        rev = "v1.12.1";
> -        hash = "sha256-RT5u+TDvWxG5EVQEYj931EZyrHUSAqK73OKDAascAwA=";
> -      };
> +      "1.11" = "1.11.1";
> +      latest = "1.12.1";
>      }
> -    .${ninjaRelease} or (throw "Unsupported Ninja release: ${ninjaRelease}");
> +    .${ninjaRelease};
> +
> +  src = fetchFromGitHub {
> +    owner = "ninja-build";
> +    repo = "ninja";
> +    rev = "v${finalAttrs.version}";
> +    hash =
> +      {
> +        # TODO: Remove Ninja 1.11 as soon as possible.
> +        "1.11" = "sha256-LvV/Fi2ARXBkfyA1paCRmLUwCh/rTyz+tGMg2/qEepI=";
> +        latest = "sha256-RT5u+TDvWxG5EVQEYj931EZyrHUSAqK73OKDAascAwA=";
> +      }
> +      .${ninjaRelease} or (throw "Unsupported Ninja release: ${ninjaRelease}");
> +  };
>  
>    depsBuildBuild = [ buildPackages.stdenv.cc ];
>  
> ```
> 
> That way we can keep conforming to the docs.

This patch looks reasonable, would you be willing to open a PR for it @dtomvan ?
