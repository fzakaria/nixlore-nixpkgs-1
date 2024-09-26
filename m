From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add backup & restore scripts
Date: Thu, 26 Sep 2024 20:56:55 +0000
Message-ID: <278704.rc1777725125@nixpkgs.nixlore.dev>
In-Reply-To: <278704@nixpkgs.nixlore.dev>
References: <278704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278704#discussion_r1777725125
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-backup.nix b/nixos/modules/services/web-apps/nextcloud-backup.nix
> @@ -0,0 +1,199 @@
> [...]
> +        hostFlag = if cfg.database.createLocally then "-h localhost" else "-h ${cfg.config.dbhost}";
> +        passwordFlag =
> +          if cfg.config.dbpassFile != null
> +          then ''
> +            -p "$(cat ${cfg.config.dbpassFile})"
> +          ''
> +          else "";
> +        commonFlags = hostFlag + " -u ${cfg.config.dbuser} " + passwordFlag;

same question here but with services.mysqlBackup
