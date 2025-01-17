From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgis: add sfcgal support
Date: Fri, 17 Jan 2025 11:29:51 +0000
Message-ID: <366650.rc1920058931@nixpkgs.nixlore.dev>
In-Reply-To: <366650.rc1919783475@nixpkgs.nixlore.dev>
References: <366650@nixpkgs.nixlore.dev> <366650.rc1919783475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366650#discussion_r1920058931
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/postgis.nix b/pkgs/servers/sql/postgresql/ext/postgis.nix
> @@ -87,7 +92,7 @@ buildPostgresqlExtension (finalAttrs: {
>      "--with-gdalconfig=${gdal}/bin/gdal-config"
>      "--with-jsondir=${json_c.dev}"
>      "--disable-extension-upgrades-install"
> -  ];
> +  ] ++ lib.optional withSfcgal "--with-sfcgal=${sfcgal}/bin/sfcgal-config";

😅 didn't think at all about cross-compilation. I'll try to fix it in a follow-up, even though it's still an unknown beast for me for sure. Thanks for the review!
