From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wkhtmltopdf: unbreak package
Date: Tue, 16 Jul 2024 13:21:56 +0000
Message-ID: <327641.rc1679387048@nixpkgs.nixlore.dev>
In-Reply-To: <327641.patch.d8db11eeb6ae@nixpkgs.nixlore.dev>
References: <327641@nixpkgs.nixlore.dev> <327641.patch.d8db11eeb6ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327641#discussion_r1679387048
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix b/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix
> @@ -57,16 +58,24 @@ let
> [...]
>      ];
>  
> -    unpackPhase = "tar -xf $src";
> +    unpackPhase = ''
> +      runHook preUnpack
> +
> +      mkdir pkg
> +      dpkg-deb -x $src pkg

Does fetchzip decompress it? idk
