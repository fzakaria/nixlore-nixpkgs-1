From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxd: use networkd for DHCP/RA
Date: Thu, 08 Feb 2024 16:57:12 +0000
Message-ID: <287270.rc1483303515@nixpkgs.nixlore.dev>
In-Reply-To: <287270.rc1483283330@nixpkgs.nixlore.dev>
References: <287270@nixpkgs.nixlore.dev> <287270.rc1483283330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287270#discussion_r1483303515
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/lxd/lxd-virtual-machine-image-inner.nix b/nixos/maintainers/scripts/lxd/lxd-virtual-machine-image-inner.nix
> @@ -14,7 +14,18 @@
> [...]
> -  networking.interfaces.eth0.useDHCP = true;
> +
> +  systemd.network = {
> +    enable = true;
> +    networks."50-eth0" = {
> +      matchConfig.Name = "eth0";
> +      networkConfig = {
> +        DHCP = "ipv4";

https://www.freedesktop.org/software/systemd/man/latest/systemd.network.html#DHCP=

Networkd will start a DHCPv6 client, if the RA tells it to. I think that is sufficient.
