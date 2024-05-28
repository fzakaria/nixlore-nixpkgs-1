From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] freebsd: various improvements and new packages
Date: Tue, 28 May 2024 06:21:05 +0000
Message-ID: <315176.rc1616655441@nixpkgs.nixlore.dev>
In-Reply-To: <315176.rc1616643898@nixpkgs.nixlore.dev>
References: <315176@nixpkgs.nixlore.dev> <315176.rc1616643898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315176#discussion_r1616655441
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/bin.nix b/pkgs/os-specific/bsd/freebsd/pkgs/bin.nix
> @@ -0,0 +1,92 @@
> [...]
> +  lorder,
> +  mandoc,
> +  groff,
> +  byacc,
> +  gencat,
> +}:
> +mkDerivation {
> +  pname = "bins";

This is not _every_ binary that FreeBSD has - this is just `/bin`, distinct from /usr/bin, /sbin, and /usr/sbin. This set is fairly small and is useful to bundle together a lot of fairly critical stuff. It's approximately equivalent in size and utility to coreutils or util-linux.
