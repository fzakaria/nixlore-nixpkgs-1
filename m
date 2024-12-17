From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agnos: init at 0.1.0, nixos/agnos: init
Date: Tue, 17 Dec 2024 20:21:30 +0000
Message-ID: <351678.rc1889166422@nixpkgs.nixlore.dev>
In-Reply-To: <351678.rc1888908763@nixpkgs.nixlore.dev>
References: <351678@nixpkgs.nixlore.dev> <351678.rc1888908763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351678#discussion_r1889166422
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/agnos.nix b/nixos/modules/security/agnos.nix
> @@ -0,0 +1,306 @@
> [...]
> +          CapabilityBoundingSet = lib.mkIf (port < 1024) [ "CAP_NET_BIND_SERVICE" ];
> +          AmbientCapabilities = lib.mkIf (port < 1024) [ "CAP_NET_BIND_SERVICE" ];
> +        };
> +
> +        after = [
> +          "firewall.target"
> +          "network-online.target"
> +          "nftables.service"

As far as I know, `After` does not imply `Wants` (that's why `After` is usually paired with `Wants`) nor `Requires`, only the latter of which would make the service fail to start if the referenced unit does not exist or fails to start.

The `iptables` and `no-firewall` varieties of the integration test should also ensure this.
