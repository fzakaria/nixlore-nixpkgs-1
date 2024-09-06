From: "kradalby" <kradalby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] headscale (module and package): 0.22.3 -> 0.23.0
Date: Fri, 06 Sep 2024 13:36:50 +0000
Message-ID: <340054.rc1747142125@nixpkgs.nixlore.dev>
In-Reply-To: <340054.patch.abb3b0089b3e@nixpkgs.nixlore.dev>
References: <340054@nixpkgs.nixlore.dev> <340054.patch.abb3b0089b3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340054#discussion_r1747142125
X-GitHub-Login: kradalby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -464,19 +539,17 @@ in {
> [...]
> -        ${optionalString (cfg.settings.db_password_file != null) ''
> -          export HEADSCALE_DB_PASS="$(head -n1 ${escapeShellArg cfg.settings.db_password_file})"
> +        ${optionalString (cfg.settings.database.postgres.password_file != null) ''
> +          export HEADSCALE_DATABASE_POSTGRES_PASS="$(head -n1 ${escapeShellArg cfg.settings.database.postgres.password_file})"
>          ''}
>  
> -        exec ${cfg.package}/bin/headscale serve
> +        exec ${cfg.package}/bin/headscale serve --config ${configFile}

The goal of this change is to make restarting of the service when settings have changed more reliable, I found that using the etc path was not always doing it.

The splitting of the CLI and server config also allows for the configuration to be ran without getting all the errors of the server config whenever the user is running the CLI.
