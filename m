From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/omnom: init module
Date: Mon, 25 Nov 2024 18:34:01 +0000
Message-ID: <357830.rc1857166600@nixpkgs.nixlore.dev>
In-Reply-To: <357830.patch.08cf9f301f9e@nixpkgs.nixlore.dev>
References: <357830@nixpkgs.nixlore.dev> <357830.patch.08cf9f301f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357830#discussion_r1857166600
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/omnom.nix b/nixos/modules/services/misc/omnom.nix
> @@ -0,0 +1,281 @@
> [...]
> +        "${cfg.dataDir}/templates"."L+" = settings // {
> +          argument = "${cfg.package}/share/templates";
> +        };
> +        "${cfg.settings.storage.root}"."d" = settings;
> +      }
> +      // lib.optionalAttrs (cfg.settings.db.type == "sqlite") {
> +        "${cfg.dataDir}/db.sqlite3"."f" = settings;
> +      }

I would think the application is going to create this file itself :)
