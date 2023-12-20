From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hotcrp: init at 3.0b3
Date: Wed, 20 Dec 2023 05:40:12 +0000
Message-ID: <275405.rc1432271027@nixpkgs.nixlore.dev>
In-Reply-To: <275405.patch.f7f7d3d0eba8@nixpkgs.nixlore.dev>
References: <275405@nixpkgs.nixlore.dev> <275405.patch.f7f7d3d0eba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275405#discussion_r1432271027
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hotcrp.nix b/nixos/modules/services/web-apps/hotcrp.nix
> @@ -0,0 +1,199 @@
> [...]
> +        ensureUsers = [
> +          { name = cfg.user;
> +          ensurePermissions = mapAttrs' (key: opts:
> +                # for all tables in the database named ${key}, give the hotcrp user full privileges.
> +                nameValuePair (key + ".*") "ALL PRIVILEGES"
> +                ) cfg.instances;
> +              } ];
> +            };

Could you make your left and right brackets more symmetrical?
