From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mautrix-discord: init
Date: Tue, 06 Feb 2024 07:34:35 +0000
Message-ID: <284421.rc1479329974@nixpkgs.nixlore.dev>
In-Reply-To: <284421.patch.803085133bdb@nixpkgs.nixlore.dev>
References: <284421@nixpkgs.nixlore.dev> <284421.patch.803085133bdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284421#discussion_r1479329974
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-discord.nix b/nixos/modules/services/matrix/mautrix-discord.nix
> @@ -0,0 +1,157 @@
> [...]
> +  registrationFile = "${dataDir}/discord-registration.yaml";
> +  settingsFormat = pkgs.formats.yaml { };
> +  settingsFile = settingsFormat.generate "mautrix-discord-config.yaml" cfg.settings;
> +  runtimeSettingsFile = "${dataDir}/config.yaml";
> +in {
> +  options = {
> +    services.mautrix-discord = {
> +      enable = mkEnableOption (mdDoc "Matrix to Discord hybrid puppeting/relaybot bridge");

`lib.mdDoc` is now just an alias and can be safely removed everywhere.
see https://github.com/NixOS/nixpkgs/commit/d36f950d405369abca5144b14a201bc25c4a080a and https://github.com/NixOS/nixpkgs/pull/237557
