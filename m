From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opentelemetry-collector: validate config
Date: Tue, 03 Jun 2025 07:03:32 +0000
Message-ID: <392701.rc2122913684@nixpkgs.nixlore.dev>
In-Reply-To: <392701.rc2121659282@nixpkgs.nixlore.dev>
References: <392701@nixpkgs.nixlore.dev> <392701.rc2121659282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392701#discussion_r2122913684
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/opentelemetry-collector.nix b/nixos/modules/services/monitoring/opentelemetry-collector.nix
> @@ -19,6 +19,19 @@ let
> [...]
> +      settingsFormat.generate "config.yaml" cfg.settings
> +    else
> +      cfg.configFile;
> +  conf =
> +    if cfg.validateConfigFile then
> +      pkgs.runCommandLocal "config.yaml" { inherit generatedConf; } ''
> +        cp $generatedConf $out
> +        ${getExe opentelemetry-collector} validate --config=file:$out

Ah great suggestion, I've made it only default to validating when it's a store path
