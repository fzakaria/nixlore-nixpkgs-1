From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: Fix building with clang
Date: Tue, 02 Apr 2024 06:30:26 +0000
Message-ID: <300836.rc1547203875@nixpkgs.nixlore.dev>
In-Reply-To: <300836.rc1547119527@nixpkgs.nixlore.dev>
References: <300836@nixpkgs.nixlore.dev> <300836.rc1547119527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300836#discussion_r1547203875
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
> @@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
>        url = "https://git.alpinelinux.org/aports/plain/main/busybox/0002-nslookup-sanitize-all-printed-strings-with-printable.patch?id=ed92963eb55bbc8d938097b9ccb3e221a94653f4";
>        sha256 = "sha256-vl1wPbsHtXY9naajjnTicQ7Uj3N+EQ8pRNnrdsiow+w=";
>      })
> -  ] ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) ./clang-cross.patch;
> +  ] ++ lib.optional (!stdenv.cc.isGNU) ./replace-gcc-with-cc.patch;

That's a good observation.
Perhaps I should not worry about triggering a rebuild and always apply the patch for the sake of consistency?

Nevertheless, cross-compilation still works (tested with `pkgsCross.riscv64.busybox`).
