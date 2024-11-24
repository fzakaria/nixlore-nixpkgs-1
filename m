From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd: Add support for aarch64
Date: Sun, 24 Nov 2024 03:08:15 +0000
Message-ID: <358053.rc1855338526@nixpkgs.nixlore.dev>
In-Reply-To: <358053.rc1855229838@nixpkgs.nixlore.dev>
References: <358053@nixpkgs.nixlore.dev> <358053.rc1855229838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358053#discussion_r1855338526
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

We've been able to make VM images on x86_64-freebsd for quite a long time now. We haven't put any effort into ISOs though, when I installed on real hardware I wrote the VM image to a flash drive.
We don't use filesets, we just used rsync with paths from closureInfo, which I think the nixos upstream VM images use too, though I'm not sure.
