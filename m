From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] openmpi: 4.1.6 -> 5.0.3
Date: Tue, 16 Jul 2024 20:22:08 +0000
Message-ID: <327438.rc1680021985@nixpkgs.nixlore.dev>
In-Reply-To: <327438.rc1679848671@nixpkgs.nixlore.dev>
References: <327438@nixpkgs.nixlore.dev> <327438.rc1679848671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327438#discussion_r1680021985
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
> @@ -37,12 +37,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  src =
> -    with lib.versions;
> -    fetchurl {
> -      url = "https://www.open-mpi.org/software/ompi/v${major finalAttrs.version}.${minor finalAttrs.version}/downloads/${finalAttrs.pname}-${finalAttrs.version}.tar.bz2";
> -      sha256 = "sha256-90CZRIVRbetjtTEa8SLCZRefUyig2FelZ7hdsAsR5BU=";
> -    };
> +  src = fetchurl {
> +    url = "https://www.open-mpi.org/software/ompi/v${lib.versions.majorMinor finalAttrs.version}/downloads/${finalAttrs.pname}-${finalAttrs.version}.tar.bz2";

Thanks.
