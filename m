From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd: Add support for aarch64
Date: Sun, 24 Nov 2024 03:01:12 +0000
Message-ID: <358053.rc1855337679@nixpkgs.nixlore.dev>
In-Reply-To: <358053.rc1855229838@nixpkgs.nixlore.dev>
References: <358053@nixpkgs.nixlore.dev> <358053.rc1855229838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358053#discussion_r1855337679
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/include/package.nix b/pkgs/os-specific/bsd/freebsd/pkgs/include/package.nix
> @@ -10,11 +11,15 @@ mkDerivation {
> [...]
> +    [
> +      "contrib/libc-vis"
> +      "etc/mtree/BSD.include.dist"
> +      "sys"
> +    ]
> +    ++ lib.optionals stdenv.isAarch64 [
> +      "lib/msun/arm"
> +    ];

BTW, I don’t know if you’re at the point where you can make installer ISOs yet, and I’m not sure if you’re using filesets or similar here, but since it’s so rough to debug, fair warning that you might run into them being broken when you get to that point: https://github.com/NixOS/nixpkgs/pull/352491.
