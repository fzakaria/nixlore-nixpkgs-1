From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {gpredict, goocanvas3}: modernize, gpredict-unstable: init at 2.4.0-unstable-2024-09-17
Date: Fri, 18 Apr 2025 09:22:10 +0000
Message-ID: <374429.rc2050402794@nixpkgs.nixlore.dev>
In-Reply-To: <374429.rc2050281092@nixpkgs.nixlore.dev>
References: <374429@nixpkgs.nixlore.dev> <374429.rc2050281092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374429#discussion_r2050402794
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/goocanvas/3.x.nix b/pkgs/development/libraries/goocanvas/3.x.nix
> @@ -24,10 +25,17 @@ stdenv.mkDerivation rec {
> [...]
> -    url = "mirror://gnome/sources/goocanvas/${lib.versions.majorMinor version}/goocanvas-${version}.tar.xz";
> +    url = "mirror://gnome/sources/goocanvas/${lib.versions.majorMinor finalAttrs.version}/goocanvas-${finalAttrs.version}.tar.xz";
>      sha256 = "06j05g2lmwvklmv51xsb7gm7rszcarhm01sal41jfp0qzrbpa2k7";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://gitlab.gnome.org/Archive/goocanvas/-/commit/d025d0eeae1c5266063bdc1476dbdff121bcfa57.patch";

Ah, did anubis break this? It might be worth modifying fetchurl to solve anubis challenges.
