From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: harden systemd unit, add more options.
Date: Mon, 28 Oct 2024 05:20:38 +0000
Message-ID: <350737.rc1818389674@nixpkgs.nixlore.dev>
In-Reply-To: <350737.rc1817916948@nixpkgs.nixlore.dev>
References: <350737@nixpkgs.nixlore.dev> <350737.rc1817916948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350737#discussion_r1818389674
X-GitHub-Login: Shawn8901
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

Why not? That works fine if it's passed via systemd tools (Load credentials).
The vmagent module is capable of doing so.

https://github.com/NixOS/nixpkgs/blob/18536bf04cd71abd345f9579158841376fdd0c5a/nixos/modules/services/monitoring/vmagent.nix#L95
