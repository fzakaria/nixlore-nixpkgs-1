From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Imhex darwin
Date: Sat, 27 Jul 2024 21:36:18 +0000
Message-ID: <330303.rc1694020995@nixpkgs.nixlore.dev>
In-Reply-To: <330303.rc1693912883@nixpkgs.nixlore.dev>
References: <330303@nixpkgs.nixlore.dev> <330303.rc1693912883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330303#discussion_r1694020995
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imhex/package.nix b/pkgs/by-name/im/imhex/package.nix
> @@ -60,29 +62,33 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> -  # rsync is used here so we can not copy the _schema.json files
>    postInstall = ''
>      mkdir -p $out/share/imhex
> -    rsync -av --exclude="*_schema.json" ${patterns_src}/{constants,encodings,includes,magic,patterns} $out/share/imhex
> +    cp -aR ${patterns_src}/{constants,encodings,includes,magic,patterns} $out/share/imhex
> +    find $out/share/imhex -name '*_schema.json' -exec rm {} \;

What was the motivation for the removal of rsync? Was it necessary?
