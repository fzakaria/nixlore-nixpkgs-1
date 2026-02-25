From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add supermicro fan control
Date: Wed, 25 Feb 2026 00:13:42 +0000
Message-ID: <390801.rc2850155363@nixpkgs.nixlore.dev>
In-Reply-To: <390801.patch.19dfe08906a7@nixpkgs.nixlore.dev>
References: <390801@nixpkgs.nixlore.dev> <390801.patch.19dfe08906a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390801#discussion_r2850155363
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/smfc.nix b/nixos/modules/hardware/smfc.nix
> @@ -0,0 +1,171 @@
> [...]
> +          ExecStartPre = lib.strings.optionalString cfg.restartMc ''
> +            echo 1 | ${cfg.package}/bin/ipmi_bmc_reset.sh
> +          '';
> +          ExecStart = "${cfg.package}/bin/smfc -o 1 -l ${toString cfg.debug} -c ${smConfig} ${lib.escapeShellArgs cfg.extraArgs}";
> +          Restart = "on-failure";
> +          RestartSec = 5;
> +        };
> +        # disksup requires bash

Please patch the package instead
