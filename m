From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd: Add support for aarch64
Date: Sat, 23 Nov 2024 17:18:17 +0000
Message-ID: <358053.rc1855229838@nixpkgs.nixlore.dev>
In-Reply-To: <358053.patch.2b02a18ef799@nixpkgs.nixlore.dev>
References: <358053@nixpkgs.nixlore.dev> <358053.patch.2b02a18ef799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358053#discussion_r1855229838
X-GitHub-Login: alyssais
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

I wonder if this should be unconditional, for the same reason we make patches unconditional where possible? (So that contributors using a different architecture don't notice if e.g. something has moved around when updating.)
