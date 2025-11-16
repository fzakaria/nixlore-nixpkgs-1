From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prometheus-mktxp-exporter NixOS module init + mktxp bump
Date: Sun, 16 Nov 2025 08:46:51 +0000
Message-ID: <422550.rc2531755924@nixpkgs.nixlore.dev>
In-Reply-To: <422550.patch.ae74d48e5ea2@nixpkgs.nixlore.dev>
References: <422550@nixpkgs.nixlore.dev> <422550.patch.ae74d48e5ea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422550#discussion_r2531755924
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mktxp.nix b/nixos/modules/services/monitoring/prometheus/exporters/mktxp.nix
> @@ -0,0 +1,586 @@
> [...]
> +        https://github.com/akpw/mktxp
> +
> +        Note that setting this option is mutually exclusive with setting
> +        the `settings` option.
> +      '';
> +    };
> +
> +    settings =

It seems completely overkill to declare and slightly painful to maintain all of these options here. I imagine it could easily lead to a lot of renames/removed option imports over time.

Is it the case that the rendered config file needs to have all of these options in order for the program to accept it? If so, could you instead limit the options to those you know people want to change and/or those with weird type conversions, and then just add the rest of the defaults via the `recursiveUpdate` further up?
