From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Tue, 19 Nov 2024 17:28:18 +0000
Message-ID: <332699.rc1848777340@nixpkgs.nixlore.dev>
In-Reply-To: <332699.patch.ee64681a635b@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.patch.ee64681a635b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1848777340
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/finance/taler/common.nix b/nixos/modules/services/finance/taler/common.nix
> @@ -0,0 +1,117 @@
> [...]
> +      };
> +    };
> +
> +    networking.firewall = lib.mkIf cfg.openFirewall {
> +      allowedTCPPorts = [ cfg.settings."${talerComponent}".PORT ];
> +    };
> +
> +    environment.systemPackages = [ cfg.package ];

Some commands, like `taler-config` and the ones using `taler-config` requires the `gnunet` package as well (for `gnunet-config`) I'm not sure if it's actually a good idea to include the gnunet package here - but I'm mentioning it anyways. Maybe we could wrap or resholve them?
