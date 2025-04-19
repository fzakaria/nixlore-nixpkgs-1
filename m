From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] cmake: 3.31.7 -> 4.1.1
Date: Sat, 19 Apr 2025 08:35:07 +0000
Message-ID: <394444.rc2051431395@nixpkgs.nixlore.dev>
In-Reply-To: <394444.rc2051416308@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev> <394444.rc2051416308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444#discussion_r2051431395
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

> typically: put an empty (or fake) hash, see how it crashes, replace. You might be able to do some tricks with `nix-prefetch-url https://cmake.org/files/v4.0/cmake-4.0.0.tar.gz`, but iirc that only returns the old hash format, and i don't know how to convert.

do nix-prefetch-url, then `nix-hash --type sha256 --to-sri $hash`
