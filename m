From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] KDE Gear 24.05
Date: Thu, 23 May 2024 15:34:56 +0000
Message-ID: <313978.rc1611919875@nixpkgs.nixlore.dev>
In-Reply-To: <313978.patch.c7d9fae3fd4d@nixpkgs.nixlore.dev>
References: <313978@nixpkgs.nixlore.dev> <313978.patch.c7d9fae3fd4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313978#discussion_r1611919875
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/misc/kio-extras-kf5/default.nix b/pkgs/kde/misc/kio-extras-kf5/default.nix
> @@ -14,11 +14,16 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "kio-extras-kf5";
> -  inherit (sources.${pname}) version;
> +  version = "24.02.2";
>  
> -  src = sources.${pname};
> +  src = fetchurl {
> +    url = "https://download.kde.org/stable/release-service/${version}/src/kio-extras-kf5-${version}.tar.xz";

This should use the mirror:// style URL
