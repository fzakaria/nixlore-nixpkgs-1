From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scrutiny-collector: init at 0.7.2
Date: Wed, 14 Feb 2024 04:11:47 +0000
Message-ID: <287582.rc1488860997@nixpkgs.nixlore.dev>
In-Reply-To: <287582.patch.14f82f081fba@nixpkgs.nixlore.dev>
References: <287582@nixpkgs.nixlore.dev> <287582.patch.14f82f081fba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287582#discussion_r1488860997
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/scrutiny-collector.nix b/nixos/modules/services/monitoring/scrutiny-collector.nix
> @@ -0,0 +1,141 @@
> [...]
> +                cmd = "${cfg.package}/bin/collector-metrics run";
> +                args = lib.cli.toGNUCommandLineShell { } {
> +                  inherit (cfg) api-endpoint log-file debug host-id;
> +                  config = if cfg.config-path != null then cfg.config-path else configFile;
> +                };
> +              in
> +              {
> +                ExecStart = "${cmd} ${args}";

is `cmd` changed at all here? can we just do
```suggestion
                ExecStart = "${lib.getExe cfg.package} run ${args}";
```
and remove the def above?
