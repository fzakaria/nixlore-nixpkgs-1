From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/omnom: init module
Date: Fri, 22 Nov 2024 16:36:52 +0000
Message-ID: <357830.rc1854250007@nixpkgs.nixlore.dev>
In-Reply-To: <357830.rc1853767619@nixpkgs.nixlore.dev>
References: <357830@nixpkgs.nixlore.dev> <357830.rc1853767619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357830#discussion_r1854250007
X-GitHub-Login: eljamm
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

Those permissions seem sensible to me: `user=rw` and `group,other=r`. But it's probably better to just let the program handle this.
