From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add backup & restore scripts
Date: Thu, 04 Jan 2024 20:10:46 +0000
Message-ID: <278704.rc1442207084@nixpkgs.nixlore.dev>
In-Reply-To: <278704@nixpkgs.nixlore.dev>
References: <278704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278704#discussion_r1442207084
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -93,6 +93,176 @@ let
> [...]
>    '';
>  
> +  dbBackupRestore =
> +    if cfg.config.dbtype == "sqlite"
> +    then
> +      {
> +        # The sqlite database is automatically backed up since it's contained in the datadir
> +        backupFileName = "data/nextcloud.db";

`nextcloud` above is actually `${config.services.nextcloud.config.dbname}`.
