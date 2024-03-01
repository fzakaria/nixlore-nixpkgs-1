From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/miniflux: add option to disable configuring a local postgresql db
Date: Fri, 01 Mar 2024 10:56:52 +0000
Message-ID: <289009.rc1508828876@nixpkgs.nixlore.dev>
In-Reply-To: <289009.patch.cb5f2a8e872a@nixpkgs.nixlore.dev>
References: <289009@nixpkgs.nixlore.dev> <289009.patch.cb5f2a8e872a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289009#discussion_r1508828876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
> @@ -81,8 +91,10 @@ in
> [...]
>        description = "Miniflux service";
>        wantedBy = [ "multi-user.target" ];
> -      requires = [ "miniflux-dbsetup.service" ];
> -      after = [ "network.target" "postgresql.service" "miniflux-dbsetup.service" ];
> +      requires = lib.optional cfg.createDatabaseLocally "miniflux-dbsetup.service";
> +      after =
> +        [ "network.target" ]
> +        ++ lib.optionals cfg.createDatabaseLocally [ "postgresql.service" "miniflux-dbsetup.service" ];

```suggestion
      after = [ "network.target" ]
        ++ lib.optionals cfg.createDatabaseLocally [ "postgresql.service" "miniflux-dbsetup.service" ];
```
