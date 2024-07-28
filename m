From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Imhex darwin
Date: Sun, 28 Jul 2024 07:46:09 +0000
Message-ID: <330303.rc1694148592@nixpkgs.nixlore.dev>
In-Reply-To: <330303.rc1694089099@nixpkgs.nixlore.dev>
References: <330303@nixpkgs.nixlore.dev> <330303.rc1694089099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330303#discussion_r1694148592
X-GitHub-Login: afh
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

What can we do to avoid use of rsync? It feels unnecessary...
