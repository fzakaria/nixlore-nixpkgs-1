From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Imhex darwin
Date: Sun, 28 Jul 2024 12:43:06 +0000
Message-ID: <330303.rc1694239578@nixpkgs.nixlore.dev>
In-Reply-To: <330303.rc1694089099@nixpkgs.nixlore.dev>
References: <330303@nixpkgs.nixlore.dev> <330303.rc1694089099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330303#discussion_r1694239578
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imhex/package.nix b/pkgs/by-name/im/imhex/package.nix
> @@ -60,29 +78,41 @@ stdenv.mkDerivation rec {
> [...]
> +    (lib.cmakeBool "USE_SYSTEM_NLOHMANN_JSON" true)
> +    (lib.cmakeBool "USE_SYSTEM_YARA" true)
>    ];
>  
> -  # rsync is used here so we can not copy the _schema.json files
>    postInstall = ''
>      mkdir -p $out/share/imhex
>      rsync -av --exclude="*_schema.json" ${patterns_src}/{constants,encodings,includes,magic,patterns} $out/share/imhex

Great! That matches the answers I got from the author. Thank you. 
Is the share folder relevant on Darwin or should we only do that on Linux?
