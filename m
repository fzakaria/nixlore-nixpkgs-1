From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxd: use networkd for DHCP/RA
Date: Thu, 08 Feb 2024 16:44:35 +0000
Message-ID: <287270.rc1483287200@nixpkgs.nixlore.dev>
In-Reply-To: <287270.patch.73e19e1a8dba@nixpkgs.nixlore.dev>
References: <287270@nixpkgs.nixlore.dev> <287270.patch.73e19e1a8dba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287270#discussion_r1483287200
X-GitHub-Login: mkg20001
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

we should also set
```
  networking.useNetworkd = true;
  networking.dhcpcd.enable = false;
  services.resolved.dnssec = "false";
```
