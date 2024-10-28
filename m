From: "ngerstle" <ngerstle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: harden systemd unit, add more options.
Date: Mon, 28 Oct 2024 01:11:59 +0000
Message-ID: <350737.rc1818251528@nixpkgs.nixlore.dev>
In-Reply-To: <350737.rc1817916948@nixpkgs.nixlore.dev>
References: <350737@nixpkgs.nixlore.dev> <350737.rc1817916948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350737#discussion_r1818251528
X-GitHub-Login: ngerstle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/victoriametrics/default.nix b/nixos/modules/services/databases/victoriametrics/default.nix
> @@ -0,0 +1,186 @@
> [...]
> +          ${cfg.package}/bin/victoria-metrics \
> +              -storageDataPath=${workingDir} \
> +              -httpListenAddr=${bindAddr} \
> +              -retentionPeriod=${cfg.retentionTime} \
> +              -promscrape.config=${generatedPrometheusYml} \
> +              ${lib.escapeShellArgs cfg.extraFlags}
> +        '';
> +        DynamicUser = true;

(I'd add that moving to a static/set user becomes important if `vmagent` needs secrets to scrape sources of metrics- passing an agenix encrypted secret to a service using `DynamicUser` isn't feasible, I don't think?)
