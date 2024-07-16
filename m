From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wkhtmltopdf: unbreak package
Date: Tue, 16 Jul 2024 13:25:35 +0000
Message-ID: <327641.rc1679393629@nixpkgs.nixlore.dev>
In-Reply-To: <327641.rc1679387048@nixpkgs.nixlore.dev>
References: <327641@nixpkgs.nixlore.dev> <327641.rc1679387048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327641#discussion_r1679393629
X-GitHub-Login: zimbatm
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

Technally yes, there is one package doing it, pkgs/by-name/te/tetrio-desktop/package.nix. All of the others are using fetchurl.

I prefer using fetchurl as the hash is on the content and can be easily calculated separately.
