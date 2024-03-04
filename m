From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/miniflux: add option to disable configuring a local postgresql db
Date: Mon, 04 Mar 2024 08:05:03 +0000
Message-ID: <289009.rc1510729034@nixpkgs.nixlore.dev>
In-Reply-To: <289009.rc1508828431@nixpkgs.nixlore.dev>
References: <289009@nixpkgs.nixlore.dev> <289009.rc1508828431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289009#discussion_r1510729034
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
> @@ -51,14 +61,14 @@ in
> [...]
> -    services.miniflux.config =  {
> +    services.miniflux.config = {
>        LISTEN_ADDR = mkDefault defaultAddress;
> -      DATABASE_URL = "user=miniflux host=/run/postgresql dbname=miniflux";
> +      DATABASE_URL = lib.mkIf cfg.createDatabaseLocally "user=miniflux host=/run/postgresql dbname=miniflux";
>        RUN_MIGRATIONS = 1;
>        CREATE_ADMIN = 1;
>      };

I think we should keep it like this to make sure that the database url needs `mkForce` to change when `createDatabaseLocally` is enabled and must be configured explicitly otherwise.
