From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccache: 4.9.1 -> 4.10
Date: Fri, 31 May 2024 10:53:08 +0000
Message-ID: <315714.rc1622228367@nixpkgs.nixlore.dev>
In-Reply-To: <315714.patch.d148e5a6dad2@nixpkgs.nixlore.dev>
References: <315714@nixpkgs.nixlore.dev> <315714.patch.d148e5a6dad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315714#discussion_r1622228367
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/ccache/package.nix b/pkgs/by-name/cc/ccache/package.nix
> @@ -39,32 +47,38 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    perl
> +  ];
> +  buildInputs = [
> +    fmt
> +    hiredis
> +    xxHash
> +    zstd
>    ];

As suggested by @kira-bruneau, this is necessary to still build if the check phase is disabled by an override.
```suggestion

  cmakeFlags = lib.optional (!finalAttrs.finalPackage.doCheck) "-DENABLE_TESTING=OFF";

```
