From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Sun, 11 Aug 2024 09:57:10 +0000
Message-ID: <329721.rc1712951994@nixpkgs.nixlore.dev>
In-Reply-To: <329721.patch.5eee6cf40ad4@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev> <329721.patch.5eee6cf40ad4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#discussion_r1712951994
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

I think we should have fewer feature flags here unless there’s a truly compelling reason for people to individually toggle each one. Is this for bootstrap purposes? If so, I’d prefer a single `minimal ? false` or such.

Note that `e2fsprogs` is actually portable, despite what you might think, so we don’t really need a platform conditional here (unless you have ambitions of getting this to run on Windows).
