From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: allow lighthouse the CAP_NET_BIND_SERVICE capability if serving dns
Date: Thu, 29 Feb 2024 05:41:09 +0000
Message-ID: <292016.rc1507041044@nixpkgs.nixlore.dev>
In-Reply-To: <292016.rc1505449331@nixpkgs.nixlore.dev>
References: <292016@nixpkgs.nixlore.dev> <292016.rc1505449331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292016#discussion_r1507041044
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
> @@ -227,9 +256,9 @@ in
> [...]
>          }) enabledNetworks);
>  
> -    # Open the chosen ports for UDP.
> -    networking.firewall.allowedUDPPorts =
> -      unique (mapAttrsToList (netName: netCfg: netCfg.listen.port) enabledNetworks);
> +    # Open the chosen ports for UDP, as well as the dns port if serving dns
> +    networking.firewall.allowedUDPPorts = unique ((mapAttrsToList (netName: netCfg: netCfg.listen.port) enabledNetworks) ++
> +      (mapAttrsToList(netName: netCfg: netCfg.dns.port)) enabledNetworks);

This will conflict with https://github.com/NixOS/nixpkgs/pull/280836 FYI. And this is a fine way to do it, though I would add a filter for networks with DNS enabled.

Edit: and openFirewall = true.
