From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Sun, 28 Jul 2024 20:41:40 +0000
Message-ID: <329721.rc1694321050@nixpkgs.nixlore.dev>
In-Reply-To: <329721.patch.5eee6cf40ad4@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev> <329721.patch.5eee6cf40ad4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#discussion_r1694321050
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xar/package.nix b/pkgs/by-name/xa/xar/package.nix
> @@ -0,0 +1,178 @@
> [...]
> +      zlib
> +      libxml2
> +    ]
> +    ++ lib.optionals withExt2 [ e2fsprogs ]
> +    ++ lib.optionals withAcl [ acl ]
> +    ++ lib.optionals withBzip2 [ bzip2 ]
> +    ++ lib.optionals withLzma [ xz ]
> +    ++ lib.optionals stdenv.hostPlatform.isMusl [ musl-fts ];

```suggestion
    ++ lib.optional withExt2 e2fsprogs
    ++ lib.optional withAcl acl
    ++ lib.optional withBzip2 bzip2
    ++ lib.optional withLzma xz
    ++ lib.optional stdenv.hostPlatform.isMusl musl-fts;
```
nit
