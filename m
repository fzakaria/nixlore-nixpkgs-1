From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prometheus-mktxp-exporter NixOS module init + mktxp bump
Date: Sun, 09 Nov 2025 23:41:45 +0000
Message-ID: <422550.rc2508402975@nixpkgs.nixlore.dev>
In-Reply-To: <422550.patch.ae74d48e5ea2@nixpkgs.nixlore.dev>
References: <422550@nixpkgs.nixlore.dev> <422550.patch.ae74d48e5ea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422550#discussion_r2508402975
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mktxp.nix b/nixos/modules/services/monitoring/prometheus/exporters/mktxp.nix
> @@ -0,0 +1,586 @@
> [...]
> +      cfg.configFile
> +    else
> +      let
> +        mktxpSettings = {
> +          MKTXP.listen = "${cfg.listenAddress}:${toString cfg.port}";
> +        };
> +        merged = recursiveUpdate mktxpSettings cfg.settings;
> +      in

The only nitpick I can come up with is that I would pull this part out into separate variable instead of another `let in` nested in `else`.
