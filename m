From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rundeck: init
Date: Mon, 18 May 2026 10:47:04 +0000
Message-ID: <375846.rc3258261890@nixpkgs.nixlore.dev>
In-Reply-To: <375846.patch.ea9083e1572b@nixpkgs.nixlore.dev>
References: <375846@nixpkgs.nixlore.dev> <375846.patch.ea9083e1572b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375846#discussion_r3258261890
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rundeck.nix b/nixos/modules/services/web-apps/rundeck.nix
> @@ -0,0 +1,653 @@
> [...]
> +          type = lib.types.nullOr lib.types.path;
> +          default = null;
> +          description = "Path to a file containing the database password";
> +          example = "/run/secrets/rundeck-db-password";
> +        };
> +      };
> +
> +      settings = lib.mkOption {

why provide top level attributes if you're also providing `settings`? It would be cleaner to put everything in the same place, under settings. this would be more in-line with [rfc 0042](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) as well
