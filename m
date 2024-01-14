From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avidemux: fix missing libraries at startup
Date: Sun, 14 Jan 2024 21:20:59 +0000
Message-ID: <265545.rc1451805288@nixpkgs.nixlore.dev>
In-Reply-To: <265545.rc1451787453@nixpkgs.nixlore.dev>
References: <265545@nixpkgs.nixlore.dev> <265545.rc1451787453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265545#discussion_r1451805288
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/avidemux/default.nix b/pkgs/applications/video/avidemux/default.nix
> @@ -57,7 +57,12 @@ stdenv.mkDerivation rec {
> [...]
>    buildCommand = let
>      wrapWith = makeWrapper: filename:
> -      "${makeWrapper} ${filename} --set ADM_ROOT_DIR $out --prefix LD_LIBRARY_PATH : ${libXext}/lib";
> +      ''
> +        ${makeWrapper} ${filename} \
> +          --set ADM_ROOT_DIR $out \
> +          --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libXext (placeholder "out") ]} \
> +          --prefix LD_LIBRARY_PATH : $out/lib

I understand why my first attempt at applying @Ma27's suggestion is wrong now: having `placeholder "out"` as in the list passed to `makeLibraryPath` already does what the second `--prefix` is trying to do.

But I agree, [`makeLibraryPath`'s documentation](https://github.com/NixOS/nixpkgs/blob/master/lib/strings.nix#L198) says it appends the `/lib` already, so _also_ having `${placeholder "out"}/lib` in the list seems like it'll generate a `/lib/lib` path, which doesn't seem right.

Anyway, third attempt just pushed.  I confirmed it builds and launches cleanly.
