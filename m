From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd: Add support for aarch64
Date: Sun, 24 Nov 2024 02:58:06 +0000
Message-ID: <358053.rc1855337469@nixpkgs.nixlore.dev>
In-Reply-To: <358053.rc1855229838@nixpkgs.nixlore.dev>
References: <358053@nixpkgs.nixlore.dev> <358053.rc1855229838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358053#discussion_r1855337469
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

Practically, not very high, Most of the changes I can find on releng branches (where security updates go) are for the kernel or tools. I'll remove the conditionals
