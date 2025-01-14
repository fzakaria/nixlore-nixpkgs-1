From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sonarr: add settings option
Date: Tue, 14 Jan 2025 20:45:22 +0000
Message-ID: <373576.rc1915576126@nixpkgs.nixlore.dev>
In-Reply-To: <373576.rc1914681128@nixpkgs.nixlore.dev>
References: <373576@nixpkgs.nixlore.dev> <373576.rc1914681128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373576#discussion_r1915576126
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sonarr.nix b/nixos/modules/services/misc/sonarr.nix
> @@ -48,26 +82,41 @@ in
> [...]
> -      wantedBy = [ "multi-user.target" ];
> +    systemd.services.sonarr =
> +      let
> +        # add empty ApiKey so it can be replaced afterwards
> +        configContent =
> +          settingsCombined // (lib.optionalAttrs (cfg.apiKeyFile != "") { ApiKey = "#APIKEY#"; });
> +        configFile = settingsFormat.generate "sonarr-config.xml" { Config = configContent; };
> +      in

done
