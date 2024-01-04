From: "Triton171" <Triton171@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add backup & restore scripts
Date: Thu, 04 Jan 2024 21:57:02 +0000
Message-ID: <278704.rc1442289803@nixpkgs.nixlore.dev>
In-Reply-To: <278704.rc1442207084@nixpkgs.nixlore.dev>
References: <278704@nixpkgs.nixlore.dev> <278704.rc1442207084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278704#discussion_r1442289803
X-GitHub-Login: Triton171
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

Thanks, I fixed it in the latest version.
