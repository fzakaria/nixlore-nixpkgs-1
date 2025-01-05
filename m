From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: don't configure the database if `createDatabase == false`
Date: Sun, 05 Jan 2025 05:12:31 +0000
Message-ID: <268849.rc1903198085@nixpkgs.nixlore.dev>
In-Reply-To: <268849.patch.181453de99b7@nixpkgs.nixlore.dev>
References: <268849@nixpkgs.nixlore.dev> <268849.patch.181453de99b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268849#discussion_r1903198085
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -400,12 +413,31 @@ in
> [...]
>            and `ensureDatabases` doesn't have any effect.
>          '';
>        }
>      ];
>  
> +    services.gitea.database = lib.mkMerge [
> +      (lib.mkIf cfg.database.createDatabase {
> +        host = lib.mkDefault "127.0.0.1";

I am slightly undecided if we could drop the moDefault here but since it would be an annoying breaking change for some I think we should just leave it as is for now
