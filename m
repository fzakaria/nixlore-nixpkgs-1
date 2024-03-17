From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 17 Mar 2024 13:39:35 +0000
Message-ID: <296581.rc1527514974@nixpkgs.nixlore.dev>
In-Reply-To: <296581.patch.c4c830967bda@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.patch.c4c830967bda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1527514974
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libc.nix b/pkgs/os-specific/bsd/freebsd/by-name/libc.nix
> @@ -0,0 +1,263 @@
> [...]
> +    NIX_LDFLAGS+=" -L$out/lib"
> +
> +    make -C $BSDSRCDIR/lib/libc_nonshared $makeFlags
> +    make -C $BSDSRCDIR/lib/libc_nonshared $makeFlags install
> +
> +    mkdir $BSDSRCDIR/lib/libmd/sys
> +    make -C $BSDSRCDIR/lib/libmd $makeFlags
> +    make -C $BSDSRCDIR/lib/libmd $makeFlags install

Can't this be deduplicated a lot by using ``for a in b c``?
