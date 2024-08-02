From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] firefly-iii-data-importer: create nixos module for the data importer
Date: Fri, 02 Aug 2024 13:09:10 +0000
Message-ID: <331524.rc1701827519@nixpkgs.nixlore.dev>
In-Reply-To: <331524.rc1701145165@nixpkgs.nixlore.dev>
References: <331524@nixpkgs.nixlore.dev> <331524.rc1701145165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331524#discussion_r1701827519
X-GitHub-Login: litchipi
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

I tried this, it creates a very very complex setup for such a tool.
The PHP builtin server is problematic as it's singlethreaded, but for the use case of such a service it's not really a problem ?
I got something, but it just makes it overly complicated imo
