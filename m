From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scrutiny-collector: init at 0.7.2
Date: Sat, 10 Feb 2024 14:01:06 +0000
Message-ID: <287582.rc1485122488@nixpkgs.nixlore.dev>
In-Reply-To: <287582.patch.14f82f081fba@nixpkgs.nixlore.dev>
References: <287582@nixpkgs.nixlore.dev> <287582.patch.14f82f081fba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287582#discussion_r1485122488
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/scrutiny-collector.nix b/nixos/modules/services/monitoring/scrutiny-collector.nix
> @@ -0,0 +1,123 @@
> [...]
> +              (if cfg.api-endpoint != null then "--api-endpoint ${cfg.api-endpoint}" else null)
> +              (if cfg.log-file != null then "--log-file ${cfg.log-file}" else null)
> +              (if cfg.debug then "--debug" else null)
> +              (if cfg.host-id != null then "--host-id ${cfg.host-id}" else null)
> +            ] [
> +              (lib.filter (arg: arg != null))
> +              (lib.concatStringsSep " ")
> +            ];

```suggestion
            args = lib.cli.toGNUCommandLineShell { } {
              inherit (cfg) api-endpoint log-file debug host-id;
            };
```
