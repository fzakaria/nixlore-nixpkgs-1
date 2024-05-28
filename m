From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] freebsd: various improvements and new packages
Date: Tue, 28 May 2024 06:07:59 +0000
Message-ID: <315176.rc1616642604@nixpkgs.nixlore.dev>
In-Reply-To: <315176.patch.2bf350788ce6@nixpkgs.nixlore.dev>
References: <315176@nixpkgs.nixlore.dev> <315176.patch.2bf350788ce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315176#discussion_r1616642604
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/bin.nix b/pkgs/os-specific/bsd/freebsd/pkgs/bin.nix
> @@ -0,0 +1,92 @@
> [...]
> +    make -C $BSDSRCDIR/lib/libsm $makeFlags
> +
> +    make -C $BSDSRCDIR/bin/sh $makeFlags "CC=${pkgsBuildBuild.stdenv.cc}/bin/cc" CFLAGS="-D__unused= -D__printf0like\(a,b\)= -D__dead2=" ${
> +      lib.optionalString (!stdenv.buildPlatform.isFreeBSD) "MK_PIE=no "
> +    }mkbuiltins mksyntax mktokens mknodes
> +    make -C $BSDSRCDIR/bin/csh $makeFlags "CC=${pkgsBuildBuild.stdenv.cc}/bin/cc" CFLAGS="-D__unused= -D__printf0like\(a,b\)= -D__dead2= -I$BSDSRCDIR/contrib/tcsh -I." ${
> +      lib.optionalString (!stdenv.buildPlatform.isFreeBSD) "MK_PIE=no "
> +    }gethost

Why are other utilities independently packaged but these are not?
