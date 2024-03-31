From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firewall-nftables: use named set for runtime manipulation
Date: Sun, 31 Mar 2024 01:55:51 +0000
Message-ID: <275371.rc1545523862@nixpkgs.nixlore.dev>
In-Reply-To: <275371.patch.95ad7433744c@nixpkgs.nixlore.dev>
References: <275371@nixpkgs.nixlore.dev> <275371.patch.95ad7433744c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275371#discussion_r1545523862
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall-nftables.nix b/nixos/modules/services/networking/firewall-nftables.nix
> @@ -72,6 +82,30 @@ in
> [...]
> +          flags interval
> +          auto-merge
> +          ${writeElements (portsToNftSet cfg.allowedUDPPorts cfg.allowedUDPPortRanges)}
> +        }
> +
> +        set interface-ports {
> +          comment "Interface-specific open ports"
> +          type ifname . inet_proto . inet_service

Maybe use `inet_proto . inet_service` tuple to unify tcp-ports and udp-ports as well? I think it's good to have consistency between ports and interface-ports.
