From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless: paperless-scheduler PrivateNetwork=false
Date: Wed, 22 Jan 2025 16:01:32 +0000
Message-ID: <374662.rc1925577307@nixpkgs.nixlore.dev>
In-Reply-To: <374662.rc1925504347@nixpkgs.nixlore.dev>
References: <374662@nixpkgs.nixlore.dev> <374662.rc1925504347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374662#discussion_r1925577307
X-GitHub-Login: tebriel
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

That sounds reasonable @SuperSandro2000.
