From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] redmine: Rework module and update package
Date: Mon, 25 Mar 2024 16:11:17 +0000
Message-ID: <298740.rc1537852762@nixpkgs.nixlore.dev>
In-Reply-To: <298740.patch.ddd15dc2d92f@nixpkgs.nixlore.dev>
References: <298740@nixpkgs.nixlore.dev> <298740.patch.ddd15dc2d92f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298740#discussion_r1537852762
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
> @@ -395,9 +395,13 @@ in
> [...]
>          # handle database.passwordFile & permissions
> -        DBPASS=${optionalString (cfg.database.passwordFile != null) "$(head -n1 ${cfg.database.passwordFile})"}
>          cp -f ${databaseYml} "${cfg.stateDir}/config/database.yml"
> -        sed -e "s,#dbpass#,$DBPASS,g" -i "${cfg.stateDir}/config/database.yml"
> +
> +        ${optionalString (cfg.database.passwordFile != null) ''
> +          DBPASS="$(head -n1 ${cfg.database.passwordFile})"
> +          sed -e "s,#dbpass#,$DBPASS,g" -i "${cfg.stateDir}/config/database.yml"

You could replace `sed` with `replace-secret` to prevent errors with passwords containing `,` and other weird characters. Also it prevents the secret from being leaked through `/proc/<pid>/cmdline`.
```suggestion
          chmod u+w '${cfg.stateDir}/config/database.yml'
          ${lib.getExe pkgs.replace-secret} '#dbpass#' '${cfg.database.passwordFile}' '${cfg.stateDir}/config/database.yml'
```
