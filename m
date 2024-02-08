From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxd: use networkd for DHCP/RA
Date: Thu, 08 Feb 2024 17:05:14 +0000
Message-ID: <287270.rc1483313557@nixpkgs.nixlore.dev>
In-Reply-To: <287270.rc1483287200@nixpkgs.nixlore.dev>
References: <287270@nixpkgs.nixlore.dev> <287270.rc1483287200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287270#discussion_r1483313557
X-GitHub-Login: megheaiulian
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

Why would  `services.resolved.dnssec` need to be disabled?
