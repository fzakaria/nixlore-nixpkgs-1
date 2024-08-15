From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] canaille: init at 0.0.56, add module
Date: Thu, 15 Aug 2024 16:32:08 +0000
Message-ID: <333225.rc1718665820@nixpkgs.nixlore.dev>
In-Reply-To: <333225.rc1718562262@nixpkgs.nixlore.dev>
References: <333225@nixpkgs.nixlore.dev> <333225.rc1718562262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333225#discussion_r1718665820
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/canaille.nix b/nixos/modules/services/security/canaille.nix
> @@ -0,0 +1,391 @@
> [...]
> +      source = settingsFormat.generate "config.toml" (filterConfig cfg.settings);
> +      user = "canaille";
> +      group = "canaille";
> +    };
> +
> +    # Secrets management is unfortunately done in a semi stateful way, due to these constraints:
> +    # - Canaille uses Pydantic, which currently only accepts an env file or a single
> +    #   directory (SECRETS_DIR) for loading settings from files.

I don't think so. Secrets management in NixOS is a bit of a WIP, but the current convention is to define one file per secret. That file can then be deployed by hand or using tools like sops-nix, agenix. Unless we could tell Pydantic to look in a specfic file for a specific config value (independent of its filename), this would be the (suboptimal) way to go.
