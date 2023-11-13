From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/postgresql: document psql 15 changes
Date: Mon, 13 Nov 2023 15:42:39 +0000
Message-ID: <267238.rc1391291367@nixpkgs.nixlore.dev>
In-Reply-To: <267238.patch.84355b18b18c@nixpkgs.nixlore.dev>
References: <267238@nixpkgs.nixlore.dev> <267238.patch.84355b18b18c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267238#discussion_r1391291367
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -39,6 +39,77 @@ By default, PostgreSQL stores its databases in {file}`/var/lib/postgresql/$psqlS
> [...]
> +
> +```nix
> +    systemd.services."migrate-service1-db1" = {
> +      type = "oneshot";
> +      requiredBy = "service1.service";
> +      before = "service1.service";
> +      after = "postgresql.service";
> +      serviceConfig.User = "service1";

You could also consider the variant where the User is `postgres` itself I guess?
