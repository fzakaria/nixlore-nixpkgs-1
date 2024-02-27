From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nebula: default to port 0 for hosts other than lighthouse/relay
Date: Tue, 27 Feb 2024 11:46:29 +0000
Message-ID: <280836.rc1504098120@nixpkgs.nixlore.dev>
In-Reply-To: <280836.rc1503823061@nixpkgs.nixlore.dev>
References: <280836@nixpkgs.nixlore.dev> <280836.rc1503823061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280836#discussion_r1504098120
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
> @@ -229,7 +253,7 @@ in
>  
>      # Open the chosen ports for UDP.
>      networking.firewall.allowedUDPPorts =
> -      unique (mapAttrsToList (netName: netCfg: netCfg.listen.port) enabledNetworks);
> +      unique (filter (port: port > 0) (mapAttrsToList (netName: netCfg: resolveFinalPort netCfg) enabledNetworks));

Non-lighthouse Nebula nodes do not need an inbound firewall rule.

AFAIK, the P2P connection is established with normal NAT- and firewall-punching techniques, where both nodes use outbound connections to coordinate through the lighthouse, which then eventually hands off each connection to the other node.
