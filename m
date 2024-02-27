From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nebula: default to port 0 for hosts other than lighthouse/relay
Date: Tue, 27 Feb 2024 16:28:53 +0000
Message-ID: <280836.rc1504567447@nixpkgs.nixlore.dev>
In-Reply-To: <280836.rc1503823061@nixpkgs.nixlore.dev>
References: <280836@nixpkgs.nixlore.dev> <280836.rc1503823061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280836#discussion_r1504567447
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

> how does this know which port to open on the firewall?

It doesn't; we don't open any ports when port 0 is chosen (the default for non-lighthouse and non-relay nodes) because it's not needed and because we can't (it's chosen at runtime, after the NixOS configuration is built).

> In the least, if that is the case, we should remove the line opening that port

That line exists to filter out port 0, since it's not a real port (it's reserved by the TCP/IP spec itself). We only want to add a firewall opening if the node is a lighthouse (or relay), which implies (but is not implied by) a non-zero port. In this case, we would unnecessarily open a non-lighthouse node's port if it is explicitly set, but I don't think it's a problem.

> That had been my impression as well, but locally trying to change the port to 0 resulted in not being able to connect to the computer over nebula (although maybe it was something else in my setup).

There might be another problem with your setup, I have a lighthouse node exposed to the internet on port 4242 and 4 other nodes with port 0 (i.e. randomly chosen at Nebula startup) and they can all see and connect directly to each other, even through NAT.

For reference, Nebula needs at least one "lighthouse" node that is accessible at a fixed location and port (this may involve opening firewall ports, port-forwarding on a router, and possibly setting up a DNS name). The other nodes connect to the lighthouse(s) and perform that NAT-punching handoff with whatever random port they chose when starting up.
