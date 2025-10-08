From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prometheus-mktxp-exporter NixOS module init + mktxp bump
Date: Wed, 08 Oct 2025 04:03:15 +0000
Message-ID: <422550.rc2412443346@nixpkgs.nixlore.dev>
In-Reply-To: <422550.rc2395126201@nixpkgs.nixlore.dev>
References: <422550@nixpkgs.nixlore.dev> <422550.rc2395126201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422550#discussion_r2412443346
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mktxp.nix b/nixos/modules/services/monitoring/prometheus/exporters/mktxp.nix
> @@ -0,0 +1,236 @@
> [...]
> +
> +        Note that setting this option is mutually exclusive with setting
> +        the `configuration` option.
> +      '';
> +    };
> +
> +    configuration = mkOption {
> +      type = types.attrsOf types.anything;

I think you can do what you're aiming for with the freeform type though. If you just declare the special sections as options, then the `freeformType` will decide the type of anything else.
```nix
    configuration = let
      mkMktxpSection = lib.types.submodule {
        freeformType = configurationFormat.type;
        options = {
          listen = lib.mkOption {
            type = lib.types.str;
            description = "Listen address of the mktxp exporter, e.g. 0.0.0.0:49090";
          };
          bandwidth = lib.mkOption {
            type = lib.types.bool; default = false;
            description = "Turns bandwidth metrics collection on/off.";
          };
          # etc...
        };
      };

      mkDeviceSection = lib.types.submodule {
        freeformType = configurationFormat.type;
        options = {
          enabled = lib.mkOption {
            type = lib.types.bool; default = false;
            description = "Enable metrics collection for this RouterOS device.";
          };
          hostname = lib.mkOption { type = lib.types.str; default = "localhost"; description = ""; };
          port     = lib.mkOption { type = lib.types.int; default = 8728; description = ""; };
          # etc..
        };
      };
    in lib.mkOption {
      type = lib.types.submodule {
        freeformType = lib.types.attrsOf mkDeviceSection;
        options = {
          # [MKTXP]
          MKTXP = lib.mkOption {
            type = mkMktxpSection;
            default = {};
            description = "Global MKTXP settings (rendered as the [MKTXP] section).";
          };

          # [default]
          default = lib.mkOption {
            type = mkDeviceSection;
            default = { };
            description = "Defaults for all devices (rendered as the [default] section).";
          };
        };
      };
      default = {};
      description = "Structured mktxp configuration (typed sections + freeform keys).";
    };
```
With the config above, I get the following options available in the docs
```
services.prometheus.exporters.mktxp.configuration
services.prometheus.exporters.mktxp.configuration.<name>.enabled
services.prometheus.exporters.mktxp.configuration.<name>.hostname
services.prometheus.exporters.mktxp.configuration.<name>.port
services.prometheus.exporters.mktxp.configuration.MKTXP
services.prometheus.exporters.mktxp.configuration.MKTXP.bandwidth
services.prometheus.exporters.mktxp.configuration.MKTXP.listen
services.prometheus.exporters.mktxp.configuration.default
services.prometheus.exporters.mktxp.configuration.default.enabled
services.prometheus.exporters.mktxp.configuration.default.hostname
services.prometheus.exporters.mktxp.configuration.default.port
```
By the way, you should probably rename `configuration` to `settings` - I don't think it's a hard requirement, but people tend to expect freeform settings by that name. Also see [RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) if you want to know more :)
