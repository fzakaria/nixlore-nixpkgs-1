From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafana-alloy: add NixOS module
Date: Mon, 10 Jun 2024 09:34:24 +0000
Message-ID: <318306.rc1632942503@nixpkgs.nixlore.dev>
In-Reply-To: <318306.rc1632924850@nixpkgs.nixlore.dev>
References: <318306@nixpkgs.nixlore.dev> <318306.rc1632924850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318306#discussion_r1632942503
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana-alloy.nix b/nixos/modules/services/monitoring/grafana-alloy.nix
> @@ -0,0 +1,80 @@
> [...]
> +          # allow to read the systemd journal for loki log forwarding
> +          "systemd-journal"
> +        ];
> +        ExecStart = "${lib.getExe cfg.package} run ${cfg.configPath} ${escapeShellArgs cfg.extraFlags}";
> +        ExecReload = "${pkgs.coreutils}/bin/kill -SIGHUP $MAINPID";
> +        ConfigurationDirectory = "alloy";
> +        StateDirectory = "grafana-alloy";
> +        WorkingDirectory = "%S/grafana-alloy";

~This is going too far, the systems service unit and nixos module is called "grafana-alloy", I don't want to have this diverge.~

I changed my mind, as written in the comment below. This is done.
