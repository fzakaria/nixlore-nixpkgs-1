From: "nixf-tidy-review" <nixf-tidy-review@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Imhex darwin
Date: Sat, 27 Jul 2024 21:40:00 +0000
Message-ID: <330303.rc1694021355@nixpkgs.nixlore.dev>
In-Reply-To: <330303.patch.19c568f3871f@nixpkgs.nixlore.dev>
References: <330303@nixpkgs.nixlore.dev> <330303.patch.19c568f3871f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330303#discussion_r1694021355
X-GitHub-Login: nixf-tidy-review
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imhex/package.nix b/pkgs/by-name/im/imhex/package.nix
> @@ -60,29 +67,41 @@
> [...]
>    postInstall = ''
>      mkdir -p $out/share/imhex
> -    rsync -av --exclude="*_schema.json" ${patterns_src}/{constants,encodings,includes,magic,patterns} $out/share/imhex
> +    cp -aR ${patterns_src}/{constants,encodings,includes,magic,patterns} $out/share/imhex
> +    find $out/share/imhex -name '*_schema.json' -exec rm {} \;
> +  '' + lib.optionalString stdenv.isDarwin ''
> +    mkdir -p $out/Applications
> +    mv $out/imhex.app $out/Applications

extra `.` at the end of attrpath
