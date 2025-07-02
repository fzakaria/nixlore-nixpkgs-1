From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Wed, 02 Jul 2025 12:35:27 +0000
Message-ID: <416148.rc2179941122@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2179925522@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2179925522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2179941122
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,590 @@
> [...]
> +            ENVIRONMENT = "prod";
> +          };
> +
> +          preStart = ''
> +            mkdir -p ${cfg.dataDir}/config
> +            touch ${cfg.dataDir}/config/config.yml
> +            cp ${cfgFile} ${cfg.dataDir}/config/config.yml
> +          '';

Don't think so, since tmp-files only reactivates on boot, and we need the config file to be written everytime something in the service starts/changes :)
