From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxd: use networkd for DHCP/RA
Date: Thu, 08 Feb 2024 16:41:43 +0000
Message-ID: <287270.rc1483283330@nixpkgs.nixlore.dev>
In-Reply-To: <287270.patch.73e19e1a8dba@nixpkgs.nixlore.dev>
References: <287270@nixpkgs.nixlore.dev> <287270.patch.73e19e1a8dba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287270#discussion_r1483283330
X-GitHub-Login: mkg20001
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

why just ra for ipv6? systemd can do dhcp for both and fallback to ra for v6

incus can do dhcpv6 with this network config:

ipv6.dhcp: "true"
ipv6.dhcp.stateful: "true"


also can we use `  networking.interfaces.eth0.useDHCP = true;` instead of explicitly defining everything? or is this shorthand deperacted?
