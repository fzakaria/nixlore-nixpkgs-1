From: "hbjydev" <hbjydev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafana-alloy: add NixOS module
Date: Mon, 10 Jun 2024 09:22:20 +0000
Message-ID: <318306.rc1632924850@nixpkgs.nixlore.dev>
In-Reply-To: <318306.r2107222850@nixpkgs.nixlore.dev>
References: <318306@nixpkgs.nixlore.dev> <318306.r2107222850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318306#discussion_r1632924850
X-GitHub-Login: hbjydev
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

```suggestion
        StateDirectory = "alloy";
        WorkingDirectory = "%S/alloy";
```

Again, keeping in line with upstream packaging.
