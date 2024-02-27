From: "WillPower3309" <WillPower3309@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nebula: default to port 0 for hosts other than lighthouse/relay
Date: Tue, 27 Feb 2024 08:26:05 +0000
Message-ID: <280836.rc1503823061@nixpkgs.nixlore.dev>
In-Reply-To: <280836.patch.32f56d726677@nixpkgs.nixlore.dev>
References: <280836@nixpkgs.nixlore.dev> <280836.patch.32f56d726677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280836#discussion_r1503823061
X-GitHub-Login: WillPower3309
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

Q: how does this know which port to open on the firewall? Seems the `resolveFinalPort` function just returns 4242 or 0, and in the case of 0, how will the firewall know which port nebula chose?
