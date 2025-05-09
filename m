From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-discord: init mautrix-discord module
Date: Fri, 09 May 2025 02:47:38 +0000
Message-ID: <404871.rc2080813906@nixpkgs.nixlore.dev>
In-Reply-To: <404871.patch.136d3d5cb1ac@nixpkgs.nixlore.dev>
References: <404871@nixpkgs.nixlore.dev> <404871.patch.136d3d5cb1ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404871#discussion_r2080813906
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-discord.nix b/nixos/modules/services/matrix/mautrix-discord.nix
> @@ -0,0 +1,324 @@
> [...]
> +}:
> +let
> +  dataDir = "/var/lib/mautrix-discord";
> +  registrationFile = "${dataDir}/discord-registration.yaml";
> +  cfg = config.services.mautrix-discord;
> +  settingsFormat = pkgs.formats.json { };
> +  settingsFile = "${dataDir}/config.json";
> +  settingsFileUnformatted = settingsFormat.generate "${dataDir}/config.yaml" cfg.settings;

```suggestion
  settingsFormat = pkgs.formats.yaml { };
  settingsFile = "${dataDir}/config.yaml";
  settingsFileUnformatted = settingsFormat.generate "config.yaml" cfg.settings;
```
