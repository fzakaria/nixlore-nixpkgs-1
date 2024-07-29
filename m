From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Imhex darwin
Date: Mon, 29 Jul 2024 11:02:16 +0000
Message-ID: <330303.rc1695021805@nixpkgs.nixlore.dev>
In-Reply-To: <330303.rc1694089099@nixpkgs.nixlore.dev>
References: <330303@nixpkgs.nixlore.dev> <330303.rc1694089099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330303#discussion_r1695021805
X-GitHub-Login: emilazy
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

IMO `rsync` is fine here, it’s just a souped‐up `cp` in many ways and it doesn’t have many dependencies. No objections to replacing it with `find`, though.
