From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Sun, 11 Aug 2024 12:14:34 +0000
Message-ID: <329721.rc1712974297@nixpkgs.nixlore.dev>
In-Reply-To: <329721.rc1712951994@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev> <329721.rc1712951994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#discussion_r1712974297
X-GitHub-Login: emilazy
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

Yes. My point is that both packages are `lib.platforms.unix`, so you might as well write `true` instead (and then perhaps not write the flag at all).
