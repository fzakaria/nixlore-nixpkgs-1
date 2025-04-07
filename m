From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/homebox: add 'database.createLocally'
Date: Mon, 07 Apr 2025 21:19:00 +0000
Message-ID: <396915.rc2032023040@nixpkgs.nixlore.dev>
In-Reply-To: <396915.patch.9c0996213764@nixpkgs.nixlore.dev>
References: <396915@nixpkgs.nixlore.dev> <396915.patch.9c0996213764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396915#discussion_r2032023040
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -43,16 +52,37 @@ in
> [...]
> +      })
> +
> +      (lib.mkIf cfg.database.createLocally {
> +        HBOX_DATABASE_DRIVER = "postgres";
> +        HBOX_DATABASE_HOST = "/run/postgresql";
> +        HBOX_DATABASE_USERNAME = "homebox";
> +        HBOX_DATABASE_DATABASE = "homebox";
> +        HBOX_DATABASE_PORT = "5432";

Urgh just noticed this should use the setting value.

```suggestion
        HBOX_DATABASE_PORT = toString config.services.postgresql.settings.port;
```
