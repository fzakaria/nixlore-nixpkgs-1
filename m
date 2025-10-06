From: "tsandrini" <tsandrini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prometheus-mktxp-exporter NixOS module init + mktxp bump
Date: Mon, 06 Oct 2025 12:59:55 +0000
Message-ID: <422550.rc2406143642@nixpkgs.nixlore.dev>
In-Reply-To: <422550.rc2395126201@nixpkgs.nixlore.dev>
References: <422550@nixpkgs.nixlore.dev> <422550.rc2395126201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422550#discussion_r2406143642
X-GitHub-Login: tsandrini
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

@h7x4  Thanks for the review! :heart:  I appreciate the feedback! I did some prototyping and I can't decide between two variants of replacing the current `lib.generators.toINI` with `pkgs.format.ini`, do you think that I should

a. Just use a simple `type = lib.types.submodule { freeformType = configurationFormat.type; };` and then merge the resulting configuration with the `defaultConfiguration` that I have already prepared, or
b. I could also prepare explicit options for all of the key/values that are already defined in the `defaultConfiguration`, this could be pretty nice for the end user since the description would show up directly in the NixOS options search and also be typed + if they didn't like this, they could always just pass the `configFile` directly, however, this would complicate things a bit, since there are practically 3 different INI sections

1. `MKTXP :: mkMktxpSection` => special section with its structure
2. `default :: mkDeviceSection` => device type with special meaning
3. `<device-name> :: mkDeviceSection` => generic mikrotik device, same type as the default section!

It's kinda hard to create one options submodule that would be 1:1 to the `mktxp.conf` INI file and also have the documentation and types, etc.. the closest thing that I roughly sketched out is (pasting just the relevant parts, not the entire code)

**First off, define the types**
```nix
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
    hostname = lib.mkOption { type = lib.types.str; default = "localhost"; };
    port     = lib.mkOption { type = lib.types.int; default = 8728; };
    # etc..
  };
};
```
**Then** define the options
```nix
configuration = lib.mkOption {
  type = lib.types.submodule {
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
        default = {};
        description = "Defaults for all devices (rendered as the [default] section).";
      };

      # [<device-name>]*
      devices = lib.mkOption {
        type = lib.types.attrsOf mkDeviceSection;
        default = {};
        description = ''
          Per-device sections keyed by device name.
          Each attribute becomes a [<name>] INI section.
        '';
      };
    };
  };
  default = {};
  description = "Structured mktxp configuration (typed sections + freeform keys).";
};
```
**The issue with this approach** is that it isn't 1:1 nix to INI config due to needing `configuration.devices."myDevice"`, instead of just `configuration."myDevice"`, however, the tradeoff is we get explicit documentation and typing for the user.

I am not sure, what do you think? Again, thanks for the idea and recommendation :heart: I already implemented the other suggestions you've mentioned so just meditating on this options thing.
