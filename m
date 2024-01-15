From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nebula: default to port 0 for hosts other than lighthouse/relay
Date: Mon, 15 Jan 2024 12:16:41 +0000
Message-ID: <280836.rc1452306367@nixpkgs.nixlore.dev>
In-Reply-To: <280836.patch.32f56d726677@nixpkgs.nixlore.dev>
References: <280836@nixpkgs.nixlore.dev> <280836.patch.32f56d726677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280836#discussion_r1452306367
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
> @@ -229,7 +252,7 @@ in
>  
>      # Open the chosen ports for UDP.
>      networking.firewall.allowedUDPPorts =
> -      unique (mapAttrsToList (netName: netCfg: netCfg.listen.port) enabledNetworks);
> +      unique (filter (port: port != null && port > 0) (mapAttrsToList (netName: netCfg: netCfg.listen.port) enabledNetworks));

This doesn't apply unless the port is explicitly set (i.e. lighthouses are implicitly assigned port 4242, but that port is not opened).
