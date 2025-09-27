From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/perses: init
Date: Sat, 27 Sep 2025 10:52:54 +0000
Message-ID: <411771.rc2384061563@nixpkgs.nixlore.dev>
In-Reply-To: <411771.patch.944ef0ea3b9c@nixpkgs.nixlore.dev>
References: <411771@nixpkgs.nixlore.dev> <411771.patch.944ef0ea3b9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411771#discussion_r2384061563
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/perses.nix b/nixos/modules/services/monitoring/perses.nix
> @@ -0,0 +1,105 @@
> [...]
> +    mkIf
> +    types
> +    ;
> +
> +  cfg = config.services.perses;
> +
> +  settingsFormat = pkgs.formats.yaml { };
> +  configFile = settingsFormat.generate "config.yaml" cfg.settings;

This file might contain secrets, that cannot be given as a file. Maybe use `utils.genJqSecretsReplacementSnippet` to be able to give the secrets as files in your nix-config.

See https://github.com/NixOS/nixpkgs/blob/5ee06ac3ee5e43940ae03cdcfe766a0112b04765/nixos/modules/services/web-apps/ente.nix#L209C13-L209C49 as an example.
