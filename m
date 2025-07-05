From: "minionflo" <minionflo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add soapy remote service
Date: Sat, 05 Jul 2025 15:09:55 +0000
Message-ID: <422724.rc2187358620@nixpkgs.nixlore.dev>
In-Reply-To: <422724.rc2187353544@nixpkgs.nixlore.dev>
References: <422724@nixpkgs.nixlore.dev> <422724.rc2187353544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422724#discussion_r2187358620
X-GitHub-Login: minionflo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/soapy-remote.nix b/nixos/modules/services/misc/soapy-remote.nix
> @@ -0,0 +1,47 @@
> [...]
> +      LimitRTPRIO = 99;
> +    };
> +    wantedBy = [ "multi-user.target" ];
> +  };
> +  config.networking.firewall = lib.mkIf cfg.openFirewall {
> +    allowedTCPPorts = [ cfg.port ];
> +    allowedUDPPorts = [ cfg.port ];
> +  };

fixed by cc41caacbfb47526d5d9f71779dae6b715791b90
