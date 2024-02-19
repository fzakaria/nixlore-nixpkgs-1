From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librime: reduce bundled dependencies
Date: Mon, 19 Feb 2024 23:39:25 +0000
Message-ID: <289945.rc1495088962@nixpkgs.nixlore.dev>
In-Reply-To: <289945.rc1494668223@nixpkgs.nixlore.dev>
References: <289945@nixpkgs.nixlore.dev> <289945.rc1494668223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289945#discussion_r1495088962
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

Because cc-wrapper adds an env hook to insert all buildInputs pkgs into include search path, which is unrelated on `strictDeps`. The hook is tiggered in `stdenv` by `findInputs` with condition `(( hostOffset <= targetOffset )) || exit 1`,  why `nativeBuildInputs` doesn't work.
