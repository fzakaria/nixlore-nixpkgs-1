From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workout-tracker: init at 0.10.5
Date: Tue, 26 Mar 2024 16:27:28 +0000
Message-ID: <296361.rc1539660567@nixpkgs.nixlore.dev>
In-Reply-To: <296361.rc1538083549@nixpkgs.nixlore.dev>
References: <296361@nixpkgs.nixlore.dev> <296361.rc1538083549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296361#discussion_r1539660567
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

fair point, removed.

Also having it in `default` causes issues with manual generation. So now setting it via service env, which from what I understand takes precedence over what gets added to EnvironmentFile.
