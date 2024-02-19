From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librime: reduce bundled dependencies
Date: Mon, 19 Feb 2024 15:48:30 +0000
Message-ID: <289945.rc1494756273@nixpkgs.nixlore.dev>
In-Reply-To: <289945.rc1494668223@nixpkgs.nixlore.dev>
References: <289945@nixpkgs.nixlore.dev> <289945.rc1494668223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289945#discussion_r1494756273
X-GitHub-Login: jian-lin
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

It builds fine in my [attempt][1] without adding -I for xorgproto and keysym is indeed found according to the log.
I notice that xorgproto needs to be put in buildInputs when strictDeps is true.

[1]: https://github.com/NixOS/nixpkgs/commit/a250fe47790fad05c5d71cc2e99081df794525b9
