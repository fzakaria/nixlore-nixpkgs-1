From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librime: reduce bundled dependencies
Date: Mon, 19 Feb 2024 15:18:19 +0000
Message-ID: <289945.rc1494706018@nixpkgs.nixlore.dev>
In-Reply-To: <289945.rc1494668223@nixpkgs.nixlore.dev>
References: <289945@nixpkgs.nixlore.dev> <289945.rc1494668223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289945#discussion_r1494706018
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librime/default.nix b/pkgs/development/libraries/librime/default.nix
> @@ -20,12 +20,26 @@ stdenv.mkDerivation rec {
> [...]
> +    rm --recursive --verbose include/{utf8,utf8.h,X11}
> +  '';
> +
> +
> +  preConfigure = ''
> +    cmakeFlagsArray=(
> +      $cmakeFlagsArray
> +      "-DCMAKE_CXX_FLAGS=-I${lib.getDev utf8cpp}/include/utf8cpp -I${lib.getDev xorgproto}/include"

Because librime doesn't use pkg-config and cmake to find xorgproto package and never add it into include path.
It checks  `X11/keysym.h` at first, and then add the include path, so we have to add it explictly before checking.
