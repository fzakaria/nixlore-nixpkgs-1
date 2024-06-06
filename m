From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hoppscotch-community-edition: init at 2024.3.3, add nixos module
Date: Thu, 06 Jun 2024 11:45:29 +0000
Message-ID: <317162.rc1629367067@nixpkgs.nixlore.dev>
In-Reply-To: <317162.patch.bf9033f5e0fd@nixpkgs.nixlore.dev>
References: <317162@nixpkgs.nixlore.dev> <317162.patch.bf9033f5e0fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317162#discussion_r1629367067
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/hoppscotch/default.nix b/nixos/modules/services/web-servers/hoppscotch/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +        a database yourself and make sure to create the hstore extension in it.
> +      '';
> +    };
> +
> +    environment = mkOption {
> +      type = types.attrsOf types.str;
> +      default = { };
> +      example = { DATABASE_URL = "postgresql://username:password@url:5432/dbname"; };

If we are providing secrets, we should use EnvironmentFile by systemd
