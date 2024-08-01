From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] firefly-iii-data-importer: create nixos module for the data importer
Date: Thu, 01 Aug 2024 17:53:00 +0000
Message-ID: <331524.rc1700585173@nixpkgs.nixlore.dev>
In-Reply-To: <331524.rc1700267659@nixpkgs.nixlore.dev>
References: <331524@nixpkgs.nixlore.dev> <331524.rc1700267659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331524#discussion_r1700585173
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/firefly-iii-data-importer.nix b/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
> @@ -0,0 +1,58 @@
> [...]
> +        STORAGE_PATH = "/var/lib/firefly-iii-data-importer";
> +      } // (builtins.mapAttrs (_: val: toString val) cfg.settings);
> +
> +      serviceConfig.StateDirectory = "firefly-iii-data-importer";
> +      serviceConfig.DynamicUser = true;
> +      script = ''
> +        # Initialize the storage directories
> +        cp -r ${pkgs.firefly-iii-data-importer}/storage/* $STORAGE_PATH/

Just added it, however I took the release from Github instead of building everything from scratch with the sources as I'm quite inexperienced with PHP and Laravel.
Is that ok ? Or should I take `firefly-iii` as an example and build from source ?
