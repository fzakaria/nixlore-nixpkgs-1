From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Tue, 19 Nov 2024 17:46:01 +0000
Message-ID: <332699.rc1848800228@nixpkgs.nixlore.dev>
In-Reply-To: <332699.patch.ee64681a635b@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.patch.ee64681a635b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1848800228
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/finance/taler/common.nix b/nixos/modules/services/finance/taler/common.nix
> @@ -0,0 +1,117 @@
> [...]
> +          ReadWritePaths = [ runtimeDir ];
> +          Restart = "always";
> +          RestartSec = "10s";
> +        };
> +        requires = [ "taler-${talerComponent}-dbinit.service" ];
> +        after = [ "taler-${talerComponent}-dbinit.service" ];
> +        wantedBy = [ "multi-user.target" ]; # TODO slice?
> +      }))

```suggestion
        wantedBy = [ "multi-user.target" ]; # TODO slice?
        restartTriggers = [
          config.environment.etc."taler/taler.conf".source
          config.environment.etc."taler/conf.d/${talerComponent}.conf".source
        ];
      }))
```

Since the systemd units are sourcing from their configuration from `/etc/` they won't know when the config has changed, and thus won't restart automatically. So you need something like this to inform the activation script about derivations which might have an impact.

Another solution here would likely be to build the entire `/etc/taler` folder in a single derivation, then add that derivation to `restartTriggers`. The solution I've proposed here will only restart the specific component which has any changed config (and the global options). But maybe that's ok? Does any components use values from other components' config?
