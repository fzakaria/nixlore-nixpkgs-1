From: "NukaDuka" <NukaDuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-pve-exporter: 2.3.0 -> 3.2.1
Date: Tue, 23 Jan 2024 05:53:26 +0000
Message-ID: <282963.rc1462757055@nixpkgs.nixlore.dev>
In-Reply-To: <282963.rc1462680035@nixpkgs.nixlore.dev>
References: <282963@nixpkgs.nixlore.dev> <282963.rc1462680035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282963#discussion_r1462757055
X-GitHub-Login: NukaDuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/pve.nix b/nixos/modules/services/monitoring/prometheus/exporters/pve.nix
> @@ -102,8 +122,10 @@ in
>            --${optionalString (!cfg.collectors.cluster) "no-"}collector.cluster \
>            --${optionalString (!cfg.collectors.resources) "no-"}collector.resources \
>            --${optionalString (!cfg.collectors.config) "no-"}collector.config \
> -          %d/configFile \
> -          ${toString cfg.port} ${cfg.listenAddress}
> +          ${optionalString (cfg.server.keyFile != null) "--server.keyfile ${cfg.server.keyFile} \\"}
> +          ${optionalString (cfg.server.certFile != null) "--server.certfile ${cfg.server.certFile} \\"}

Fixed
