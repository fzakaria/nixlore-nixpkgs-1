From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Thu, 27 Jun 2024 20:11:38 +0000
Message-ID: <314440.rc1657761724@nixpkgs.nixlore.dev>
In-Reply-To: <314440.rc1656961811@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev> <314440.rc1656961811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#discussion_r1657761724
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
> @@ -0,0 +1,344 @@
> [...]
> +        rad-system
> +      ];
> +
> +      networking.firewall = mkIf cfg.node.openFirewall {
> +        allowedTCPPorts = [ cfg.node.listenPort ];
> +      };
> +
> +      networking.nftables.ruleset = mkIf config.networking.nftables.enable (mkBefore ''

@SuperSandro2000, yes, `nftables` is optional, hence `config.networking.nftables.enable` is not set.
I agree that `mkIf config.networking.nftables.enable` is not needed, I'll remove it.
