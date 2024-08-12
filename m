From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Mon, 12 Aug 2024 09:18:54 +0000
Message-ID: <329721.rc1713416985@nixpkgs.nixlore.dev>
In-Reply-To: <329721.rc1712951994@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev> <329721.rc1712951994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#discussion_r1713416985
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

`acl` package is not available on macOS, but `e2fsprogs` indeed is.

> Is this for bootstrap purposes?

I wasn’t really sure what set of packages was available for darwin stdenv bootstrap so I added a feature flag for each optional dependency. Turns out it builds fine, so unless someone is working on reducing the bootstrap chain for Darwin, we can drop these flags.

>unless you have ambitions of getting this to run on Windows

I actually tried building for Windows, but the code at least needs `uid_t` and that’s a sign of a potential rabbit hole so I didn’t investigate further.
