From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lzip: add mingw support
Date: Fri, 02 Feb 2024 20:31:58 +0000
Message-ID: <285875.rc1476699202@nixpkgs.nixlore.dev>
In-Reply-To: <285875.rc1476614325@nixpkgs.nixlore.dev>
References: <285875@nixpkgs.nixlore.dev> <285875.rc1476614325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285875#discussion_r1476699202
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/lzip/default.nix b/pkgs/tools/compression/lzip/default.nix
> @@ -27,6 +30,11 @@ stdenv.mkDerivation rec {
>    doCheck = true;
>    enableParallelBuilding = true;
>  
> +  installPhase = lib.optionalString stdenv.hostPlatform.isMinGW ''

It would indeed be empty if `installPhase` evaluates to `null` instead of `""`.
