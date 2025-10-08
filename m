From: "tsandrini" <tsandrini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prometheus-mktxp-exporter NixOS module init + mktxp bump
Date: Wed, 08 Oct 2025 08:39:11 +0000
Message-ID: <422550.rc2413064096@nixpkgs.nixlore.dev>
In-Reply-To: <422550.rc2395126201@nixpkgs.nixlore.dev>
References: <422550@nixpkgs.nixlore.dev> <422550.rc2395126201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422550#discussion_r2413064096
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

@h7x4 Oh right! Probably did something wrong, I'll try it out again, thanks >.<! Regarding the `configuration -> settings`, that is something I generally follow in my modules, but when designing this module I tried copying the structure/naming scheme of other prometheus exporters and it seems like a lot of them use `configuration` and/or `configFile`

- https://github.com/NixOS/nixpkgs/blob/c6340d0caae1d4d75f02ab2f8c81ad66e8989551/nixos/modules/services/monitoring/prometheus/exporters/dnssec.nix#L15
- https://github.com/NixOS/nixpkgs/blob/c6340d0caae1d4d75f02ab2f8c81ad66e8989551/nixos/modules/services/monitoring/prometheus/exporters/idrac.nix#L36
- https://github.com/NixOS/nixpkgs/blob/c6340d0caae1d4d75f02ab2f8c81ad66e8989551/nixos/modules/services/monitoring/prometheus/exporters/junos-czerwonk.nix#L43
- https://github.com/NixOS/nixpkgs/blob/c6340d0caae1d4d75f02ab2f8c81ad66e8989551/nixos/modules/services/monitoring/prometheus/exporters/mail.nix#L181
- https://github.com/NixOS/nixpkgs/blob/c6340d0caae1d4d75f02ab2f8c81ad66e8989551/nixos/modules/services/monitoring/prometheus/exporters/mikrotik.nix#L32
- etc...

But I'm completely fine with naming it `settings` as well if you think that's better! Thanks for the help!
