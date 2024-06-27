From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Thu, 27 Jun 2024 11:23:56 +0000
Message-ID: <314440.rc1656961811@nixpkgs.nixlore.dev>
In-Reply-To: <314440.patch.88fb6d37e393@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev> <314440.patch.88fb6d37e393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#discussion_r1656961811
X-GitHub-Login: SuperSandro2000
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

Is nftables optional? If not we should assert that it is activated.

Also I don't think we need to make this here conditional. If nftables is not active, the option should just do nothing.
