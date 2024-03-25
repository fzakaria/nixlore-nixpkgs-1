From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] redmine: Rework module and update package
Date: Mon, 25 Mar 2024 20:30:43 +0000
Message-ID: <298740.rc1538198973@nixpkgs.nixlore.dev>
In-Reply-To: <298740.rc1537852762@nixpkgs.nixlore.dev>
References: <298740@nixpkgs.nixlore.dev> <298740.rc1537852762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298740#discussion_r1538198973
X-GitHub-Login: felixsinger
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

Thanks for the suggestion. Will have a look at some point later. It's not something I introduce, so I'm closing this for now.
