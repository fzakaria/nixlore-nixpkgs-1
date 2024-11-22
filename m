From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/omnom: init module
Date: Fri, 22 Nov 2024 11:42:54 +0000
Message-ID: <357830.rc1853783943@nixpkgs.nixlore.dev>
In-Reply-To: <357830.patch.08cf9f301f9e@nixpkgs.nixlore.dev>
References: <357830@nixpkgs.nixlore.dev> <357830.patch.08cf9f301f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357830#discussion_r1853783943
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/omnom.nix b/nixos/modules/services/misc/omnom.nix
> @@ -0,0 +1,182 @@
> [...]
> +                default = "${cfg.dataDir}/db.sqlite3";
> +                description = "Database connection URI.";
> +                defaultText = lib.literalExpression ''
> +                  "''${config.services.omnom.dataDir}/db.sqlite3"
> +                '';
> +              };
> +              type = lib.mkOption {
> +                type = lib.types.str;

```suggestion
                type = lib.types.enum [ "sqlite" ];
```
