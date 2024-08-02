From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] firefly-iii-data-importer: create nixos module for the data importer
Date: Fri, 02 Aug 2024 03:14:16 +0000
Message-ID: <331524.rc1701144742@nixpkgs.nixlore.dev>
In-Reply-To: <331524.patch.bbba240fbe00@nixpkgs.nixlore.dev>
References: <331524@nixpkgs.nixlore.dev> <331524.patch.bbba240fbe00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331524#discussion_r1701144742
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/firefly-iii-data-importer.nix b/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
> @@ -0,0 +1,64 @@
> [...]
> +      } // (builtins.mapAttrs (_: val: toString val) cfg.settings);
> +
> +      serviceConfig.StateDirectory = "firefly-iii-data-importer";
> +      serviceConfig.DynamicUser = true;
> +      script = ''
> +        # Initialize the storage directories
> +        cp -r ${pkgs.firefly-iii-data-importer}/storage/* $STORAGE_PATH/
> +        chmod -R 770 $STORAGE_PATH/

The storage path can be prepped using `systemd-tmpfiles`. You can refer to the firefly-iii module for the same.

If I were you, I would set `/var/lib/firefly-iii-data-importer/storage` as `$STORAGE_PATH` so that `/var/lib/firefly-iii-data-importer` could be used as a state path to, say, cache the config if desired at a later state.
