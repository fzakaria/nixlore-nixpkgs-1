From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxd: use networkd for DHCP/RA
Date: Thu, 08 Feb 2024 17:11:26 +0000
Message-ID: <287270.rc1483321082@nixpkgs.nixlore.dev>
In-Reply-To: <287270.rc1483287200@nixpkgs.nixlore.dev>
References: <287270@nixpkgs.nixlore.dev> <287270.rc1483287200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287270#discussion_r1483321082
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

dnssec enabled as a default is quite problematic, since in regular networks you often don't get a fully dnssec compliant dns resolver. dns hijacking (for captive portals, etc) and simply missing/partial dnssec are common and resolved will refuse to use the resolver if it detects anything like that, therefore breaking dns. given TLS exists the security argument here doesn't weigh too much.
