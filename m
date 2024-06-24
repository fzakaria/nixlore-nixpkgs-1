From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] shiori: 1.5.5 -> 1.7.0
Date: Mon, 24 Jun 2024 06:56:10 +0000
Message-ID: <307123.rc1650446639@nixpkgs.nixlore.dev>
In-Reply-To: <307123.patch.d6cf181343c0@nixpkgs.nixlore.dev>
References: <307123@nixpkgs.nixlore.dev> <307123.patch.d6cf181343c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307123#discussion_r1650446639
X-GitHub-Login: h7x4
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

I think there is a case to be made for instances that use external databases here, but I don't have any clever solutions at the moment. Maybe append `&& config.services.{postgresql,mysql}.enable`? Just to be sure - this does not fail if these paths does not exist, right?
