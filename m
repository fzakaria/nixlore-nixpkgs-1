From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flaresolverr: init at 3.3.21 + nixos/flaresolverr: initial commit
Date: Sun, 07 Jul 2024 12:37:04 +0000
Message-ID: <324894.rc1667685098@nixpkgs.nixlore.dev>
In-Reply-To: <324894.patch.c9c14f86dbd8@nixpkgs.nixlore.dev>
References: <324894@nixpkgs.nixlore.dev> <324894.patch.c9c14f86dbd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324894#discussion_r1667685098
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/flaresolverr.nix b/nixos/modules/services/misc/flaresolverr.nix
> @@ -0,0 +1,50 @@
> [...]
> +        RuntimeDirectory = "flaresolverr";
> +        WorkingDirectory = "/run/flaresolverr";
> +        ExecStart = "${lib.getExe cfg.package}";
> +        Restart = "on-failure";
> +      };
> +    };
> +
> +    networking.firewall = mkIf cfg.openFirewall { allowedTCPPorts = [ 8191 ]; };

please include a configuration option to set this (via `PORT` environment variable)
