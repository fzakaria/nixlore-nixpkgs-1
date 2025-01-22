From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless: paperless-scheduler PrivateNetwork=false
Date: Wed, 22 Jan 2025 15:17:52 +0000
Message-ID: <374662.rc1925504347@nixpkgs.nixlore.dev>
In-Reply-To: <374662.patch.6cafed9cf23a@nixpkgs.nixlore.dev>
References: <374662@nixpkgs.nixlore.dev> <374662.patch.6cafed9cf23a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374662#discussion_r1925504347
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -331,6 +331,8 @@ in
>          ExecStart = "${cfg.package}/bin/celery --app paperless beat --loglevel INFO";
>          Restart = "on-failure";
>          LoadCredential = lib.optionalString (cfg.passwordFile != null) "PAPERLESS_ADMIN_PASSWORD:${cfg.passwordFile}";
> +        # Needs to talk to redis server for scheduling
> +        PrivateNetwork = false;

By default we use unix sockets, so this is not required. We should probably add a option to skip the local setup and let people freely configure whatever redis.
