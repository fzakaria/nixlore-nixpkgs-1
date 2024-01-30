From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/prometheus-exporters: add exportarr-sonarr test
Date: Tue, 30 Jan 2024 23:27:29 +0000
Message-ID: <285119.rc1472112120@nixpkgs.nixlore.dev>
In-Reply-To: <285119.patch.4851b2be0184@nixpkgs.nixlore.dev>
References: <285119@nixpkgs.nixlore.dev> <285119.patch.4851b2be0184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285119#discussion_r1472112120
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
> @@ -257,6 +257,47 @@ let
> [...]
> +        # testing for real data is tricky, because the api key can not be preconfigured
> +        apiKeyFile = pkgs.writeText "dummy-api-key" "eccff6a992bc2e4b88e46d064b26bb4e";
> +      };
> +      metricProvider = {
> +        services.sonarr.enable = true;
> +        systemd.services.sonarr.serviceConfig.ExecStartPre =
> +          let
> +            sonarr_config = pkgs.writeText "config.xml" ''

should I use ` builtins.toXML` or is this fine?
