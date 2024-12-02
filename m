From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: add 'database.createLocally'
Date: Mon, 02 Dec 2024 10:55:33 +0000
Message-ID: <359563.rc1865642799@nixpkgs.nixlore.dev>
In-Reply-To: <359563.rc1860963560@nixpkgs.nixlore.dev>
References: <359563@nixpkgs.nixlore.dev> <359563.rc1860963560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359563#discussion_r1865642799
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -248,11 +247,34 @@ in
> [...]
> +      ensureUsers = [{
> +        name = config.services.paperless.user;
> +        ensureDBOwnership = true;
> +      }];
> +    };
> +
> +    services.paperless.settings = lib.mkIf cfg.database.createLocally {
> +      PAPERLESS_DBHOST = "/run/postgresql";

Added all of `PAPERLESS_DBENGINE`, `PAPERLESS_DBNAME`, `PAPERLESS_DBUSER` as well.
