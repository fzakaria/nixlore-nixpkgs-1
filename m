From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pgbouncer: rework RFC42 integration
Date: Fri, 22 Nov 2024 16:02:11 +0000
Message-ID: <356965.rc1854185201@nixpkgs.nixlore.dev>
In-Reply-To: <356965.rc1848000872@nixpkgs.nixlore.dev>
References: <356965@nixpkgs.nixlore.dev> <356965.rc1848000872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356965#discussion_r1854185201
X-GitHub-Login: Ma27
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

Reformulated it a little more.
