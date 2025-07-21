From: "jalil-salame" <jalil-salame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuned: init at 2.25.1
Date: Mon, 21 Jul 2025 08:33:37 +0000
Message-ID: <357480.rc2218524623@nixpkgs.nixlore.dev>
In-Reply-To: <357480.patch.3eeb7ad06ae1@nixpkgs.nixlore.dev>
References: <357480@nixpkgs.nixlore.dev> <357480.patch.3eeb7ad06ae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357480#discussion_r2218524623
X-GitHub-Login: jalil-salame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/tuned.nix b/nixos/modules/services/hardware/tuned.nix
> @@ -0,0 +1,155 @@
> [...]
> +          };
> +        };
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    assertions = [

Should conflict with [`services.power-profiles-daemon.enable`](https://search.nixos.org/options?channel=25.05&show=services.power-profiles-daemon.enable&from=0&size=50&sort=relevance&type=packages&query=power-profiles) as they are incompatible, people need `services.power-profiles-daemon` then they should use `tuned-ppd`. Maybe we can setup `tuned-ppd` if `services.power-profiles-daemon` is enabled?

AFAIK some DEs (like GNOME and KDE) automatically enable `services.power-profiles-daemon` so this would create a conflict.
