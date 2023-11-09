From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules/services/web-apps/miniflux: fix permissions for PostgreSQL 15
Date: Thu, 09 Nov 2023 22:06:48 +0000
Message-ID: <266511.rc1388634439@nixpkgs.nixlore.dev>
In-Reply-To: <266511.patch.31bbd8b76c90@nixpkgs.nixlore.dev>
References: <266511@nixpkgs.nixlore.dev> <266511.patch.31bbd8b76c90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266511#discussion_r1388634439
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
> @@ -73,6 +74,8 @@ in
>          name = dbUser;
>          ensurePermissions = {
>            "DATABASE ${dbName}" = "ALL PRIVILEGES";
> +          "SCHEMA public" = "CREATE";
> +          "ALL TABLES IN SCHEMA public" = "ALL PRIVILEGES";

And this shouldn't be needed with the `preStart` script.
