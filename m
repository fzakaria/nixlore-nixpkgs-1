From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] headscale (module and package): 0.22.3 -> 0.23.0
Date: Mon, 09 Sep 2024 15:01:04 +0000
Message-ID: <340054.rc1750433656@nixpkgs.nixlore.dev>
In-Reply-To: <340054.rc1747142125@nixpkgs.nixlore.dev>
References: <340054@nixpkgs.nixlore.dev> <340054.rc1747142125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340054#discussion_r1750433656
X-GitHub-Login: SuperSandro2000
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

```suggestion
        exec ${lib.getExe cfg.package} serve --config ${configFile}
```



> The splitting of the CLI and server config also allows for the configuration to be ran without getting all the errors of the server config whenever the user is running the CLI.

Otherwise I personally would have never noticed half of them.

Also this could easily be achieved by using restartTriggers.

I always prefer using /etc/ because that allows to quickly change the file in place to quickly debug things.
