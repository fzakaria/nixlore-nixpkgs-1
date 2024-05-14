From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pgbouncer: add services.pgbouncer.settings option
Date: Tue, 14 May 2024 15:51:57 +0000
Message-ID: <308700.rc1600282034@nixpkgs.nixlore.dev>
In-Reply-To: <308700.rc1599971666@nixpkgs.nixlore.dev>
References: <308700@nixpkgs.nixlore.dev> <308700.rc1599971666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308700#discussion_r1600282034
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/pgbouncer.nix b/nixos/modules/services/monitoring/prometheus/exporters/pgbouncer.nix
> @@ -116,35 +120,24 @@ in
> [...]
> -          ]
> -            ++ cfg.extraFlags)}";
> -      in
> -      {
> -        ExecStart = "${startScript}/bin/pgbouncer-start";
> -      };
> +    script = concatStringsSep " " ([
> +      "${pkgs.prometheus-pgbouncer-exporter}/bin/pgbouncer_exporter"

Done. Also added package option.
