From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add iroh service
Date: Thu, 04 Jul 2024 23:23:45 +0000
Message-ID: <324648.rc1666105137@nixpkgs.nixlore.dev>
In-Reply-To: <324648.patch.bc3957bfd7a4@nixpkgs.nixlore.dev>
References: <324648@nixpkgs.nixlore.dev> <324648.patch.bc3957bfd7a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324648#discussion_r1666105137
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/iroh.nix b/nixos/modules/services/network-filesystems/iroh.nix
> @@ -0,0 +1,275 @@
> [...]
> +  # iroh, if not replaced) and any extra nodes defined by the user.
> +  relaySettings = cfg.relayNodes // cfg.extraRelayNodes;
> +
> +  # The config file should be located in the data directory and is NOT created by default. All
> +  # values are optional, including the file itself.
> +  configFormat = pkgs.formats.toml { };
> +  #configFile = configFormat.generate "${cfg.dataDir}/iroh.config.toml" relaySettings;
> +  configFile = configFormat.generate "/var/lib/iroh/iroh.config.toml" relaySettings;

this won't place a file under `/var/lib/iroh`

does `iroh` accept an immutable config file and directory? if so we should use the `IROH_CONFIG_DIR` environment variable to create a directory of configuration files...

maybe something like this: 

`environment.etc."iroh/iroh.config.toml".source = configFormat.generate "iroh.config.toml" relaySettings;`
