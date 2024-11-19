From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pgbouncer: rework RFC42 integration
Date: Tue, 19 Nov 2024 09:43:12 +0000
Message-ID: <356965.rc1848000872@nixpkgs.nixlore.dev>
In-Reply-To: <356965.patch.2995b3825e14@nixpkgs.nixlore.dev>
References: <356965@nixpkgs.nixlore.dev> <356965.patch.2995b3825e14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356965#discussion_r1848000872
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/pgbouncer.nix b/nixos/modules/services/databases/pgbouncer.nix
> @@ -3,14 +3,21 @@ let
> [...]
> +    (lib.mkRemovedOptionModule
>        [ "services" "pgbouncer" "logFile" ]
> -      [ "services" "pgbouncer" "settings" "pgbouncer" "log_file" ])
> +      ''
> +        `services.pgbouncer.logFile` has been removed, use `services.pgbouncer.settings.pgbouncer.logfile`
> +        instead.
> +
> +        Please note that the new option expects an absolute path and doesn't whereas the old option

```suggestion
        Please note that the new option expects an absolute path and the new one doesn't whereas the old option
```
