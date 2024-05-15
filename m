From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Wed, 15 May 2024 06:02:05 +0000
Message-ID: <311836.rc1600989365@nixpkgs.nixlore.dev>
In-Reply-To: <311836.patch.888dee445d72@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.patch.888dee445d72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1600989365
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libc/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/libc/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +
> +    make -C $BSDSRCDIR/lib/librpcsvc $makeFlags
> +    make -C $BSDSRCDIR/lib/librpcsvc $makeFlags install
> +    symlink_so rpcsv
> +
> +    make -C $BSDSRCDIR/lib/libutil $makeFlags
> +    make -C $BSDSRCDIR/lib/libutil $makeFlags install
> +    symlink_so util

What packages have you tried compiling with this libc? I found that there were actually a bunch more libraries on freebsd which were required pretty much constantly, once you got into more interesting applications, like rust packages and stuff built with meson.
