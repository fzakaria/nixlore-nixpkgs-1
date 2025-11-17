From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Mon, 17 Nov 2025 19:44:19 +0000
Message-ID: <423867.rc2535319928@nixpkgs.nixlore.dev>
In-Reply-To: <423867.patch.b0cb5d3e8f52@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.patch.b0cb5d3e8f52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2535319928
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
> @@ -0,0 +1,729 @@
> [...]
> +              databaseActuallyCreateLocally
> +              -> (cfg.user == cfg.database.user && cfg.database.user == cfg.database.name);
> +            message = ''
> +              For local automatic database provisioning (services.dawarich.database.createLocally == true) with peer
> +                authentication (services.dawarich.database.host == "/run/postgresql") to work services.dawarich.user
> +                and services.dawarich.database.user must be identical.
> +            '';
> +          }

This is not true, you can also have those permissions over the wire or when using 127.0.0.1
