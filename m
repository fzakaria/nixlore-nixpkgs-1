From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watchdogd: init at 4.0; add module
Date: Wed, 01 Nov 2023 03:30:47 +0000
Message-ID: <264552.rc1378358153@nixpkgs.nixlore.dev>
In-Reply-To: <264552.patch.58cbe00eb63f@nixpkgs.nixlore.dev>
References: <264552@nixpkgs.nixlore.dev> <264552.patch.58cbe00eb63f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264552#discussion_r1378358153
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/watchdogd.nix b/nixos/modules/services/monitoring/watchdogd.nix
> @@ -0,0 +1,128 @@
> [...]
> +      ${plugin} {
> +        enabled  = true
> +        interval = ${toString pcfg.interval}
> +        logmark  = ${toString pcfg.logmark}
> +        warning  = ${toString pcfg.warning}
> +        critical = ${toString pcfg.critical}
> +      }
> +    '';

Not a blocker, but this doesn't seem to be used apart from the `config` block. Would you mind moving it over there for better code locality?
