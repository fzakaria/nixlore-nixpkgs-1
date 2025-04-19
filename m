From: "biodranik" <biodranik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] cmake: 3.31.7 -> 4.1.1
Date: Sat, 19 Apr 2025 10:13:35 +0000
Message-ID: <394444.rc2051446407@nixpkgs.nixlore.dev>
In-Reply-To: <394444.rc2051416308@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev> <394444.rc2051416308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444#discussion_r2051446407
X-GitHub-Login: biodranik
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

@MisileLab Ah, you wrote the hash for 4.0.0, not for 4.0.1. But why is it different from the one I used before for 4.0.0 `hash = "sha256-ZTQn8PUBR1Cq//InJ/sqpgxscyypGAjPt4ziLd2eVfA=";` which passed previous CI checks?
