From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] firefly-iii-data-importer: create nixos module for the data importer
Date: Fri, 02 Aug 2024 03:15:15 +0000
Message-ID: <331524.rc1701145165@nixpkgs.nixlore.dev>
In-Reply-To: <331524.patch.bbba240fbe00@nixpkgs.nixlore.dev>
References: <331524@nixpkgs.nixlore.dev> <331524.patch.bbba240fbe00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331524#discussion_r1701145165
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/firefly-iii-data-importer.nix b/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +      serviceConfig.StateDirectory = "firefly-iii-data-importer";
> +      serviceConfig.DynamicUser = true;
> +      script = ''
> +        # Initialize the storage directories
> +        cp -r ${pkgs.firefly-iii-data-importer}/storage/* $STORAGE_PATH/
> +        chmod -R 770 $STORAGE_PATH/
> +        ${lib.getExe pkgs.php83} -S ${cfg.listenAddress}:${builtins.toString cfg.port} -t ${pkgs.firefly-iii-data-importer}/public

It would be ideal to use a combination of nginx and php-fpm here. Again, you may refer to the firefly-iii module.
