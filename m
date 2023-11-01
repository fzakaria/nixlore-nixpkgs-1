From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watchdogd: init at 4.0; add module
Date: Wed, 01 Nov 2023 03:24:02 +0000
Message-ID: <264552.rc1378355426@nixpkgs.nixlore.dev>
In-Reply-To: <264552.patch.58cbe00eb63f@nixpkgs.nixlore.dev>
References: <264552@nixpkgs.nixlore.dev> <264552.patch.58cbe00eb63f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264552#discussion_r1378355426
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/watchdogd.nix b/nixos/modules/services/monitoring/watchdogd.nix
> @@ -0,0 +1,128 @@
> [...]
> +        interval = ${toString cfg.interval}
> +        safe-exit = ${boolToString cfg.safeExit}
> +        ${mkPluginConf "filenr"}
> +        ${mkPluginConf "loadavg"}
> +        ${mkPluginConf "meminfo"}
> +        ${extraConfig}
> +      '';
> +    };

I think it would be better if this was written directly to the nix store using something like `writeFile`, instead of doing indirection via `/etc`.
