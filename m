From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] giflib: 5.2.1 -> 5.2.2, apply patch for CVE-2021-40633
Date: Mon, 08 Apr 2024 15:40:42 +0000
Message-ID: <292662.rc1556058209@nixpkgs.nixlore.dev>
In-Reply-To: <292662.patch.ce852b43b061@nixpkgs.nixlore.dev>
References: <292662@nixpkgs.nixlore.dev> <292662.patch.ce852b43b061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292662#discussion_r1556058209
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/giflib/default.nix b/pkgs/development/libraries/giflib/default.nix
> @@ -40,7 +29,9 @@ stdenv.mkDerivation rec {
>      ./mingw-install-exes.patch
>    ];
>  
> -  nativeBuildInputs = lib.optionals stdenv.isDarwin [
> +  nativeBuildInputs = [
> +    imagemagick_light

This is only used for HTML docs. Fixed in https://github.com/NixOS/nixpkgs/pull/302606.
