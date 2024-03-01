From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/miniflux: add option to disable configuring a local postgresql db
Date: Fri, 01 Mar 2024 10:56:27 +0000
Message-ID: <289009.rc1508828431@nixpkgs.nixlore.dev>
In-Reply-To: <289009.patch.cb5f2a8e872a@nixpkgs.nixlore.dev>
References: <289009@nixpkgs.nixlore.dev> <289009.patch.cb5f2a8e872a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289009#discussion_r1508828431
X-GitHub-Login: SuperSandro2000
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

Alternatively we could just mkDefault all entries and rely on the user to set this to the correct value
