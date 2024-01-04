From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Thu, 04 Jan 2024 07:57:47 +0000
Message-ID: <278454.rc1441438662@nixpkgs.nixlore.dev>
In-Reply-To: <278454.rc1440433334@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.rc1440433334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1441438662
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
> @@ -0,0 +1,108 @@
> [...]
> +      };
> +
> +      serviceConfig = {
> +        DynamicUser = true;
> +        User = "mealie";
> +        ExecStartPre = let
> +          exec = pkgs.writeShellScript "startup-mealie.sh" ''
> +            ${pkgs.toybox}/bin/sed 's+script_location = alembic+script_location = ${pkg.src}/alembic+g' ${pkg.src}/alembic.ini > $ALEMBIC_CONFIG_FPATH

Indeed, that was a dirty fix for testing purpose
