From: "birkb" <birkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.drbd: 9.2.8 -> 9.2.9
Date: Wed, 31 Jul 2024 18:36:04 +0000
Message-ID: <312011.c2261167511@nixpkgs.nixlore.dev>
In-Reply-To: <312011@nixpkgs.nixlore.dev>
References: <312011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312011#issuecomment-2261167511
X-GitHub-Login: birkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps we could fetch from the GitHub repo instead?
> 
> ```diff
> diff --git a/pkgs/os-specific/linux/drbd/driver.nix b/pkgs/os-specific/linux/drbd/driver.nix
> index c2e222ad2f1f..8f4b84800f72 100644
> --- a/pkgs/os-specific/linux/drbd/driver.nix
> +++ b/pkgs/os-specific/linux/drbd/driver.nix
> @@ -1,12 +1,14 @@
> -{ stdenv, lib, fetchurl, kernel, nixosTests, flex, coccinelle, python3 }:
> +{ stdenv, lib, fetchFromGitHub, kernel, nixosTests, flex, coccinelle, python3 }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "drbd";
> -  version = "9.2.9";
> +  version = "9.2.10";
>  
> -  src = fetchurl {
> -    url = "https://pkg.linbit.com//downloads/drbd/9/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
> -    hash = "sha256-MLG0hGvAjjkNxhszbpnb8fkzWUQC1zPhkeOaU0V5x3g=";
> +  src = fetchFromGitHub {
> +    owner = "LINBIT";
> +    repo = "drbd";
> +    rev = "drbd-${finalAttrs.version}";
> +    hash = "sha256-O77nVnbk0rSS2vI/+jG1jgDIiFmttGFNUgnw3x6WqPk=";
>    };
>  
>    hardeningDisable = [ "pic" ];
> ```

`pkg.linbit.com` contains the cleaned up version of the code that can directly be used. It is the official LinBIT source.
