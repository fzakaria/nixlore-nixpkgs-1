From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prometheus-mktxp-exporter NixOS module init + mktxp bump
Date: Wed, 08 Oct 2025 03:34:35 +0000
Message-ID: <422550.rc2412416263@nixpkgs.nixlore.dev>
In-Reply-To: <422550.patch.ae74d48e5ea2@nixpkgs.nixlore.dev>
References: <422550@nixpkgs.nixlore.dev> <422550.patch.ae74d48e5ea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422550#discussion_r2412416263
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mktxp.nix b/nixos/modules/services/monitoring/prometheus/exporters/mktxp.nix
> @@ -0,0 +1,236 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  serviceOpts = {
> +    # The `mktxp` CLI requires `which` to properly initialize
> +    # https://github.com/akpw/mktxp/blob/f2299ee5c264bb1a3d1d2bb781a4e63495e9c641/mktxp/cli/options.py#L233
> +    path = [ pkgs.which ];

This should probably be added in a wrapper to the package.
