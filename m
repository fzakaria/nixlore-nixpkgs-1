From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd: Add support for aarch64
Date: Sat, 23 Nov 2024 21:45:30 +0000
Message-ID: <358053.rc1855274250@nixpkgs.nixlore.dev>
In-Reply-To: <358053.rc1855229838@nixpkgs.nixlore.dev>
References: <358053@nixpkgs.nixlore.dev> <358053.rc1855229838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358053#discussion_r1855274250
X-GitHub-Login: artemist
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

We've been doing things conditionally to reduce rebuilds. It would also reduce the scope of the tree that would cause mass rebuilds if we make filtered source fixed-output (I had a prototype a while ago but it was more complexity than I wanted to merge int)
