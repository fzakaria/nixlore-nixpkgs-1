From: "CaptainJawZ" <CaptainJawZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] shiori: 1.5.5 -> 1.7.0
Date: Sat, 29 Jun 2024 21:37:55 +0000
Message-ID: <307123.rc1660004766@nixpkgs.nixlore.dev>
In-Reply-To: <307123.rc1650446639@nixpkgs.nixlore.dev>
References: <307123@nixpkgs.nixlore.dev> <307123.rc1650446639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307123#discussion_r1660004766
X-GitHub-Login: CaptainJawZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/shiori.nix b/nixos/modules/services/web-apps/shiori.nix
> @@ -56,9 +76,14 @@ in {
> [...]
>            # For SSL certificates, and the resolv.conf
>            "/etc"
> -        ];
> +        ] ++
> +        lib.optional (lib.strings.hasInfix "postgres" cfg.databaseUrl)
> +          "/run/postgresql" ++
> +        lib.optional (lib.strings.hasInfix "mysql" cfg.databaseUrl)
> +          "/var/run/mysqld";

Good suggestion! implemented that check and worked like a charm! it's good to be extra secure.
