From: "WillPower3309" <WillPower3309@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nebula: default to port 0 for hosts other than lighthouse/relay
Date: Tue, 27 Feb 2024 16:00:48 +0000
Message-ID: <280836.rc1504517491@nixpkgs.nixlore.dev>
In-Reply-To: <280836.rc1503823061@nixpkgs.nixlore.dev>
References: <280836@nixpkgs.nixlore.dev> <280836.rc1503823061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280836#discussion_r1504517491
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

That had been my impression as well, but locally trying to change the port to 0 resulted in not being able to connect to the computer over nebula (although maybe it was something else in my setup). In the least, if that is the case, we should remove the line opening that port
