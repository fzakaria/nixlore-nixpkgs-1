From: "WillPower3309" <WillPower3309@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: allow lighthouse the CAP_NET_BIND_SERVICE capability if serving dns
Date: Wed, 28 Feb 2024 07:01:36 +0000
Message-ID: <292016.rc1505449331@nixpkgs.nixlore.dev>
In-Reply-To: <292016.patch.b000c7ad80d1@nixpkgs.nixlore.dev>
References: <292016@nixpkgs.nixlore.dev> <292016.patch.b000c7ad80d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292016#discussion_r1505449331
X-GitHub-Login: WillPower3309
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

is there a better way to do this? I was trying to fit a `lists.optional` in there to only open the DNS port when the dns is enabled, but wasn't sure where to add it. I am relatively new to the nixlang so appreciate any guidance here :smiley:
