From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: 16.4 -> 17.0
Date: Fri, 25 Oct 2024 19:16:13 +0000
Message-ID: <345260.rc1817228239@nixpkgs.nixlore.dev>
In-Reply-To: <345260.rc1792148370@nixpkgs.nixlore.dev>
References: <345260@nixpkgs.nixlore.dev> <345260.rc1792148370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345260#discussion_r1817228239
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -150,7 +152,8 @@ let
>        ++ lib.optionals stdenv'.hostPlatform.isLinux [ "--with-pam" ]
>        # This could be removed once the upstream issue is resolved:
>        # https://postgr.es/m/flat/427c7c25-e8e1-4fc5-a1fb-01ceff185e5b%40technowledgy.de
> -      ++ lib.optionals (stdenv'.hostPlatform.isDarwin && atLeast "16") [ "LDFLAGS_EX_BE=-Wl,-export_dynamic" ];
> +      ++ lib.optionals (stdenv'.hostPlatform.isDarwin && atLeast "16") [ "LDFLAGS_EX_BE=-Wl,-export_dynamic" ]
> +      ++ lib.optionals (atLeast "17") [ "--without-perl" ];

perl is needed for building the docs. But now that it is available, configure would also build `plperl`, which was not intended. Thus `--without-perl` disables `plperl`.
