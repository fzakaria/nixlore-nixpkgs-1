From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prometheus-mktxp-exporter NixOS module init + mktxp bump
Date: Wed, 01 Oct 2025 16:04:08 +0000
Message-ID: <422550.rc2395126201@nixpkgs.nixlore.dev>
In-Reply-To: <422550.patch.ae74d48e5ea2@nixpkgs.nixlore.dev>
References: <422550@nixpkgs.nixlore.dev> <422550.patch.ae74d48e5ea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422550#discussion_r2395126201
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

If you use `pkgs.formats.ini`, you also get a more accurate type for this as a freeform submodule.

See example usage: https://github.com/NixOS/nixpkgs/blob/81706883222ff3d6142d0e912f6bda7044078d90/nixos/modules/services/system/zram-generator.nix
