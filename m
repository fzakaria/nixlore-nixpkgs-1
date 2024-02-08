From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxd: use networkd for DHCP/RA
Date: Thu, 08 Feb 2024 16:53:40 +0000
Message-ID: <287270.rc1483298875@nixpkgs.nixlore.dev>
In-Reply-To: <287270.rc1483287200@nixpkgs.nixlore.dev>
References: <287270@nixpkgs.nixlore.dev> <287270.rc1483287200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287270#discussion_r1483298875
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/lxd/lxd-virtual-machine-image-inner.nix b/nixos/maintainers/scripts/lxd/lxd-virtual-machine-image-inner.nix
> @@ -14,7 +14,18 @@
>      ];
>  
>    networking.useDHCP = false;
> -  networking.interfaces.eth0.useDHCP = true;
> +
> +  systemd.network = {

No, we should not `useNetworkd`, which maps `networking.interfaces` options to `networkd`. We should instead use `systemd.networkd` options directly, because it is less surprising.

DNSSEC validation is [disabled by default](https://search.nixos.org/options?channel=unstable&show=services.resolved.dnssec&from=0&size=50&sort=relevance&type=packages&query=resolved) on resolved.
