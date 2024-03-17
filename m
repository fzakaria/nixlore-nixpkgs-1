From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 17 Mar 2024 13:42:20 +0000
Message-ID: <296581.rc1527515703@nixpkgs.nixlore.dev>
In-Reply-To: <296581.rc1527514974@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.rc1527514974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1527515703
X-GitHub-Login: rhelmot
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

It can be, but I find it a lot easier to enumerate the options fully, especially when there are neighboring lines which ought to fit into the loop but have overrides applied.
