From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: add 'database.createLocally'
Date: Wed, 27 Nov 2024 15:48:14 +0000
Message-ID: <359563.rc1860898406@nixpkgs.nixlore.dev>
In-Reply-To: <359563.patch.cf1f7c10f4a6@nixpkgs.nixlore.dev>
References: <359563@nixpkgs.nixlore.dev> <359563.patch.cf1f7c10f4a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359563#discussion_r1860898406
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -320,13 +323,23 @@ in
> [...]
>      };
>  
>      systemd.services.paperless-task-queue = {
>        description = "Paperless Celery Workers";
> -      after = [ "paperless-scheduler.service" ];
> +      requires = [ ]
> +        ++ lib.optional localPostgres "postgresql.service"
> +        ;

```suggestion
      requires = lib.optional localPostgres "postgresql.service";
```
