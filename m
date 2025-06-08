From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vintagestory: init at 1.20.11
Date: Sun, 08 Jun 2025 17:13:55 +0000
Message-ID: <414845.rc2134774977@nixpkgs.nixlore.dev>
In-Reply-To: <414845.rc2134773379@nixpkgs.nixlore.dev>
References: <414845@nixpkgs.nixlore.dev> <414845.rc2134773379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414845#discussion_r2134774977
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/vintagestory.nix b/nixos/modules/services/games/vintagestory.nix
> @@ -0,0 +1,118 @@
> [...]
> +        ${lib.getExe pkgs.socat} -u STDIN PIPE:/run/vintagestory.socket
> +
> +        kill $pid
> +      '')
> +    ];
> +
> +    networking.firewall.allowedUDPPorts = lib.optionals cfg.openFirewall [ cfg.port ];
> +    networking.firewall.allowedTCPPorts = lib.optionals cfg.openFirewall [ cfg.port ];

I've been suggested the opposite at some point... which is it then? 😅
