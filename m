From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: allow lighthouse the CAP_NET_BIND_SERVICE capability if serving dns
Date: Thu, 29 Feb 2024 05:38:22 +0000
Message-ID: <292016.rc1507039263@nixpkgs.nixlore.dev>
In-Reply-To: <292016.patch.b000c7ad80d1@nixpkgs.nixlore.dev>
References: <292016@nixpkgs.nixlore.dev> <292016.patch.b000c7ad80d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292016#discussion_r1507039263
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
> @@ -181,7 +206,11 @@ in
>              dev = if (netCfg.tun.device != null) then netCfg.tun.device else "nebula.${netName}";
>            };
>            firewall = {
> -            inbound = netCfg.firewall.inbound;
> +            inbound = netCfg.firewall.inbound ++ lists.optional netCfg.dns.enable {

This should be gated behind an `openFirewall` option.
