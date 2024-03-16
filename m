From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus-fritz-exporter: init module
Date: Sat, 16 Mar 2024 14:23:18 +0000
Message-ID: <295417.rc1527180743@nixpkgs.nixlore.dev>
In-Reply-To: <295417.rc1527172184@nixpkgs.nixlore.dev>
References: <295417@nixpkgs.nixlore.dev> <295417.rc1527172184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295417#discussion_r1527180743
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/fritz.nix b/nixos/modules/services/monitoring/prometheus/exporters/fritz.nix
> @@ -0,0 +1,102 @@
> [...]
> +      type = types.path;
> +      default = yaml.generate "fritz-exporter.yaml" cfg.settings;
> +      defaultText = "A configuration file generated from the provided nix attributes settings option.";
> +      description = mdDoc ''
> +        A YAML config file which can be used to configure fritz-exporter instead of the nix-generated file.
> +      '';
> +    };
> +    settings = mkOption {

When I started writing this module I first tried out the same approach dmarc-exporter uses,
but this allowed an easier one-to-one mapping to the upstream config format (and also allows specifying settings which might not have an option in the module yet).

I see that it's inconsistent, we could switch it to the other way, but that would loose the ability to specify extra stuff, if required. 🤔 

edit: Now that I think about it, switching it to the other way should be fine, as new options probably won't get added that often

edit 2: i asked on matrix, and settings with freeformType is the current best practice for config files, so I'll keep it this way
