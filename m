From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Tue, 13 Aug 2024 06:00:21 +0000
Message-ID: <329721.rc1714708480@nixpkgs.nixlore.dev>
In-Reply-To: <329721.rc1712951994@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev> <329721.rc1712951994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#discussion_r1714708480
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xar/package.nix b/pkgs/by-name/xa/xar/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +  withExt2 ? lib.meta.availableOn stdenv.hostPlatform e2fsprogs,
> +  e2fsprogs,
> +  withAcl ? lib.meta.availableOn stdenv.hostPlatform acl,
> +  acl,
> +  withBzip2 ? true,
> +  bzip2,
> +  withLzma ? true,
> +  xz, # lzma

> does Darwin just have those headers natively?

I think it has native ACL implementation in Libc.
https://github.com/apple-oss-distributions/Libc/blob/Libc-1592.100.35/include/sys/acl.h
