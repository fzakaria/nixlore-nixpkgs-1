From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workout-tracker: init at 0.10.5
Date: Mon, 25 Mar 2024 18:51:28 +0000
Message-ID: <296361.rc1538083549@nixpkgs.nixlore.dev>
In-Reply-To: <296361.patch.466b994af99a@nixpkgs.nixlore.dev>
References: <296361@nixpkgs.nixlore.dev> <296361.patch.466b994af99a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296361#discussion_r1538083549
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/workout-tracker.nix b/nixos/modules/services/misc/workout-tracker.nix
> @@ -0,0 +1,123 @@
> [...]
> +            };
> +
> +            stateDir = lib.mkOption {
> +              default = "/var/lib/workout-tracker";
> +              type = types.str;
> +              description = "Workout-tracker data directory.";
> +            };
> +          };

I think I gave you a a bit wrong suggestion.
The `stateDir` shouldn't be part of `services.workout-tracker.settings`. 
For `address` and `port`, there are two possible ways to handle that
1. Replace them with one `WT_BIND` option that has `localhost:8000` as a default
2. Re-move them out of `services.workout-tracker.settings`. Then instead of setting `WT_BIND` in line 107, set `cfg.settings.WT_BIND = "${cfg.settings.address}:${toString cfg.settings.port}"` somewhere in the `config` block.

I see advantages and disadvantages with both options. Feel free to decide which you think is better (I would probably choose 2., but very light preference)
