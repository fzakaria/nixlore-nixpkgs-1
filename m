From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/miniflux: vendor & use upstream systemd service
Date: Tue, 10 Sep 2024 20:45:35 +0000
Message-ID: <325037.rc1752699345@nixpkgs.nixlore.dev>
In-Reply-To: <325037.patch.ef039d09941e@nixpkgs.nixlore.dev>
References: <325037@nixpkgs.nixlore.dev> <325037.patch.ef039d09941e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325037#discussion_r1752699345
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
> @@ -103,45 +105,27 @@ in
>          ++ lib.optionals cfg.createDatabaseLocally [ "postgresql.service" "miniflux-dbsetup.service" ];
>  
>        serviceConfig = {
> -        Type = "notify";
> -        ExecStart = lib.getExe cfg.package;
> +        ExecStart = [ "" "${lib.getExe cfg.package}" ];

```suggestion
        ExecStart = [ "" (lib.getExe cfg.package) ];
```
