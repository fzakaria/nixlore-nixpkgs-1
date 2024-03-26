From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workout-tracker: init at 0.10.5
Date: Tue, 26 Mar 2024 15:53:13 +0000
Message-ID: <296361.rc1539542791@nixpkgs.nixlore.dev>
In-Reply-To: <296361.rc1538083549@nixpkgs.nixlore.dev>
References: <296361@nixpkgs.nixlore.dev> <296361.rc1538083549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296361#discussion_r1539542791
X-GitHub-Login: bhankas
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

This service is intended to be served from an always on device, something that is more likely than not to be user's non-primary, non-interactive device. I think it will help to show people via example that this is what they can do to make it available over network. Also, `options.nixos.org` renders both default and example, so it should be fine.

I will remove it if you think that is a good idea, but this is my rationale.
