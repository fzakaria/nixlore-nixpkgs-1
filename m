From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 17 Mar 2024 13:38:32 +0000
Message-ID: <296581.rc1527514752@nixpkgs.nixlore.dev>
In-Reply-To: <296581.patch.cdca9d626896@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.patch.cdca9d626896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1527514752
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libncurses-tinfo.nix b/pkgs/os-specific/bsd/freebsd/by-name/libncurses-tinfo.nix
> @@ -0,0 +1,16 @@
> [...]
> +  CC_HOST = "${pkgsBuildBuild.stdenv.cc}/bin/cc";
> +  MK_TESTS = "no";
> +  preBuild = ''
> +    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
> +    make $makeFlags "CFLAGS=-D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -I$BSDSRCDIR/contrib/ncurses/ncurses -I$BSDSRCDIR/contrib/ncurses/include -I." ncurses_dll.h make_hash make_keys
> +  '';
> +
> +  #makeFlags = [

Can this be removed?
