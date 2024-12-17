From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agnos: init at 0.1.0, nixos/agnos: init
Date: Tue, 17 Dec 2024 17:10:28 +0000
Message-ID: <351678.rc1888908763@nixpkgs.nixlore.dev>
In-Reply-To: <351678.patch.7757648f8243@nixpkgs.nixlore.dev>
References: <351678@nixpkgs.nixlore.dev> <351678.patch.7757648f8243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351678#discussion_r1888908763
X-GitHub-Login: evanrichter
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

if `!useNftables` will the service never start? or will systemd realize there is no nftables.service, and start agnos as if it wasn't specified in the service ordering?
