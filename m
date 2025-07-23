From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuned: init at 2.25.1
Date: Wed, 23 Jul 2025 01:30:48 +0000
Message-ID: <357480.rc2224127304@nixpkgs.nixlore.dev>
In-Reply-To: <357480.rc2221342224@nixpkgs.nixlore.dev>
References: <357480@nixpkgs.nixlore.dev> <357480.rc2221342224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357480#discussion_r2224127304
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/tuned.nix b/nixos/modules/services/hardware/tuned.nix
> @@ -0,0 +1,242 @@
> [...]
> +            };
> +
> +            battery_detection = lib.mkEnableOption "battery detection" // {
> +              default = true;
> +            };
> +          };
> +        };
> +        default = { };

This is already done in the submodule declaration above

```
nix-repl> machine = nixos { services.tuned.enable = true; }

nix-repl> :p machine.config.services.tuned.ppdSettings
{
  battery = { balanced = "balanced-battery"; };
  main = {
    battery_detection = true;
    default = "balanced";
  };
  profiles = {
    balanced = "balanced";
    performance = "throughput-performance";
    power-saver = "powersave";
  };
}
```
