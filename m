From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] cmake: 3.31.7 -> 4.1.1
Date: Sat, 19 Apr 2025 10:09:43 +0000
Message-ID: <394444.rc2051445590@nixpkgs.nixlore.dev>
In-Reply-To: <394444.rc2051416308@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev> <394444.rc2051416308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444#discussion_r2051445590
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
> @@ -50,11 +50,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      + lib.optionalString qt5UI "-qt5UI";
> -  version = "3.31.6";
> +  version = "4.0.1";
>  
>    src = fetchurl {
>      url = "https://cmake.org/files/v${lib.versions.majorMinor finalAttrs.version}/cmake-${finalAttrs.version}.tar.gz";
> -    hash = "sha256-ZTQn8PUBR1Cq//InJ/sqpgxscyypGAjPt4ziLd2eVfA=";
> +    hash = lib.fakeHash;

> Thanks! The hash for 4.0.1 is although different on my machine:
> ```
> $ nix-prefetch-url https://cmake.org/files/v4.0/cmake-4.0.1.tar.gz
> path is '/nix/store/3kvkxl3jvg0fgk55bhxpl5sxmqkabg8a-cmake-4.0.1.tar.gz'
> 1q9119wg68vz3ki4g3yw3dkb90zpbr13vy2raar21rb31vhafc6n
> $ nix-hash --type sha256 --to-sri 1q9119wg68vz3ki4g3yw3dkb90zpbr13vy2raar21rb31vhafc6n
> sha256-1jCn4A5j5SCyUln4PUJe94O0Zhvcj0fiHH8j83gKIeE=
> ```

I accidentally posted 4.0.0's hash, your hash is right.
