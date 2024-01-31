From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/prometheus-exporters: add exportarr-sonarr test
Date: Wed, 31 Jan 2024 20:16:49 +0000
Message-ID: <285119.rc1473413490@nixpkgs.nixlore.dev>
In-Reply-To: <285119.rc1472112120@nixpkgs.nixlore.dev>
References: <285119@nixpkgs.nixlore.dev> <285119.rc1472112120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285119#discussion_r1473413490
X-GitHub-Login: ambroisie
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

Drive-by comment: it might be nice to make (some) of those configuration options part of the *arr modules? I'm mainly thinking about the port(s), log level, bind address, and API key.

Though I'm not sure how the declarative options and web-ui options would mesh.

Feel free to dismiss this, I'm just curious as I never really looked into the config files for this suite of software.
