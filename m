From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: fix error when switching between writable and none writable lovelace config
Date: Sat, 02 Dec 2023 22:06:28 +0000
Message-ID: <271760.rc1412885360@nixpkgs.nixlore.dev>
In-Reply-To: <271760.rc1412885271@nixpkgs.nixlore.dev>
References: <271760@nixpkgs.nixlore.dev> <271760.rc1412885271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271760#discussion_r1412885360
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -455,10 +455,10 @@ in {
> [...]
>          '';
>          copyLovelaceConfig = if cfg.lovelaceConfigWritable then ''
> +          rm -f "${cfg.configDir}/ui-lovelace.yaml"
>            cp --no-preserve=mode ${lovelaceConfigFile} "${cfg.configDir}/ui-lovelace.yaml"
>          '' else ''
> -          rm -f "${cfg.configDir}/ui-lovelace.yaml"
> -          ln -s /etc/home-assistant/ui-lovelace.yaml "${cfg.configDir}/ui-lovelace.yaml"
> +          ln -fs /etc/home-assistant/ui-lovelace.yaml "${cfg.configDir}/ui-lovelace.yaml"

Yeah, overwriting an existing file with a symlink works like that.
