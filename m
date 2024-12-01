From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] nixos/pgbouncer: rework RFC42 integration
Date: Sun, 01 Dec 2024 17:49:58 +0000
Message-ID: <358344.rc1864967403@nixpkgs.nixlore.dev>
In-Reply-To: <358344.patch.aa88b3cae5a9@nixpkgs.nixlore.dev>
References: <358344@nixpkgs.nixlore.dev> <358344.patch.aa88b3cae5a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358344#discussion_r1864967403
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/pgbouncer.nix b/nixos/modules/services/databases/pgbouncer.nix
> @@ -3,14 +3,20 @@ let
> [...]
>        [ "services" "pgbouncer" "logFile" ]
> -      [ "services" "pgbouncer" "settings" "pgbouncer" "log_file" ])
> +      ''
> +        `services.pgbouncer.logFile` has been removed, use `services.pgbouncer.settings.pgbouncer.logfile`
> +        instead.
> +        Please note that the new option expects an absolute path
> +        whereas the old option accepted paths relative to pgbouncer's home dir.
> +      '')

Should this still be backported by now?
