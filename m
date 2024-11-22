From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/omnom: init module
Date: Fri, 22 Nov 2024 11:27:55 +0000
Message-ID: <357830.rc1853767619@nixpkgs.nixlore.dev>
In-Reply-To: <357830.patch.08cf9f301f9e@nixpkgs.nixlore.dev>
References: <357830@nixpkgs.nixlore.dev> <357830.patch.08cf9f301f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357830#discussion_r1853767619
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/omnom.nix b/nixos/modules/services/misc/omnom.nix
> @@ -0,0 +1,182 @@
> [...]
> +          inherit (cfg) user group;
> +          mode = "0750";
> +        };
> +      }
> +      // lib.optionalAttrs (cfg.settings.db.type == "sqlite") {
> +        "${cfg.dataDir}/db.sqlite3"."f" = {
> +          inherit (cfg) user group;
> +          mode = "0644";

This seems rather arbitrary, why did you choose 664?
