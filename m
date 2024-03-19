From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pterodactyl-wings and nixos/pterodactyl-wings: init at 1.11.8
Date: Tue, 19 Mar 2024 19:09:00 +0000
Message-ID: <290495.rc1530946128@nixpkgs.nixlore.dev>
In-Reply-To: <290495.rc1530811374@nixpkgs.nixlore.dev>
References: <290495@nixpkgs.nixlore.dev> <290495.rc1530811374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290495#discussion_r1530946128
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/pterodactyl-wings.nix b/nixos/modules/services/games/pterodactyl-wings.nix
> @@ -0,0 +1,214 @@
> [...]
> +          "${pkgs.coreutils}/bin/cp ${cfgFile} \${RUNTIME_DIRECTORY}/wings.yaml"
> +          "${pkgs.bash}/bin/sh -c 'echo token: $(<${cfg.tokenFile}) >> \${RUNTIME_DIRECTORY}/wings.yaml'"
> +        ];
> +        ExecStart = "${pkgs.pterodactyl-wings}/bin/wings --config \${RUNTIME_DIRECTORY}/wings.yaml";
> +        Restart = "on-failure";
> +        RestartSec = "5s";
> +      };
> +      startLimitIntervalSec = 180;

This was from their systemd service configuration, but I'll reduce both.
