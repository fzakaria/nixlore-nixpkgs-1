From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Imhex darwin
Date: Mon, 19 Aug 2024 14:03:57 +0000
Message-ID: <330303.rc1721848053@nixpkgs.nixlore.dev>
In-Reply-To: <330303.patch.19c568f3871f@nixpkgs.nixlore.dev>
References: <330303@nixpkgs.nixlore.dev> <330303.patch.19c568f3871f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330303#discussion_r1721848053
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imhex/package.nix b/pkgs/by-name/im/imhex/package.nix
> @@ -107,6 +148,6 @@ stdenv.mkDerivation rec {
>        kashw2
>        cafkafk
>      ];
> -    platforms = platforms.linux;
> +    platforms = platforms.unix;

Since other platforms are ruled out by your throw [here](https://github.com/NixOS/nixpkgs/pull/330303/files#diff-cb182ce59baa3510525615b5be3ccdca218b8a32b330b315bfd98a29374c04bdR139),

```suggestion
    platforms = platforms.linux ++ platforms.darwin;
```

is more accurate
