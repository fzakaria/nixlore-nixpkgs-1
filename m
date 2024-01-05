From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Fri, 05 Jan 2024 10:27:22 +0000
Message-ID: <278454.rc1442714327@nixpkgs.nixlore.dev>
In-Reply-To: <278454.patch.4ebf2b54b095@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.patch.4ebf2b54b095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1442714327
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
> @@ -0,0 +1,145 @@
> [...]
> +        BASE_URL = "${cfg.protocol}://${cfg.host}:${builtins.toString cfg.port}";
> +      } // (builtins.mapAttrs (_: val: builtins.toString val) cfg.extraConfig);
> +
> +      serviceConfig = {
> +        DynamicUser = true;
> +        User = "mealie";
> +        ExecStartPre = pkgs.writeShellScript "startup-mealie.sh" ''
> +          ${lib.getExe pkgs.gnused} 's+script_location = alembic+script_location = ${pkg.src}/alembic+g' ${pkg.src}/alembic.ini > $ALEMBIC_CONFIG_FPATH

Rather than be a `sed` invocation in the service, this patch should be done in the package itself (e.g: in the `postPatch` phase) and the ini packaged up somewhere in `$out` (I don't have a good idea for the exact location yet, I'll think about it).
