From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pgbouncer: add services.pgbouncer.settings option
Date: Sat, 16 Nov 2024 15:27:57 +0000
Message-ID: <308700.rc1844998203@nixpkgs.nixlore.dev>
In-Reply-To: <308700.patch.bfb9d1825d54@nixpkgs.nixlore.dev>
References: <308700@nixpkgs.nixlore.dev> <308700.patch.bfb9d1825d54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308700#discussion_r1844998203
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/pgbouncer.nix b/nixos/modules/services/databases/pgbouncer.nix
> @@ -1,543 +1,138 @@
> [...]
> +      [ "services" "pgbouncer" "logFile" ]
> +      [ "services" "pgbouncer" "settings" "pgbouncer" "log_file" ])
> +    (lib.mkRenamedOptionModule
> +      [ "services" "pgbouncer" "listenAddress" ]
> +      [ "services" "pgbouncer" "settings" "pgbouncer" "listen_addr" ])
> +    (lib.mkRenamedOptionModule
> +      [ "services" "pgbouncer" "listenPort" ]
> +      [ "services" "pgbouncer" "settings" "pgbouncer" "listen_port" ])

This gives me

```
error: evaluation aborted with the following error message: 'Renaming error: option `services.pgbouncer.settings.pgbouncer.listen_port' does not exist.'
```

btw.
Keeping options around is also useful for a painless upgrade path.
