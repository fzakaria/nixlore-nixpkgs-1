From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: fix race between namespace setup and resolvconf
Date: Sun, 13 Oct 2024 18:27:51 +0000
Message-ID: <348305.rc1798481342@nixpkgs.nixlore.dev>
In-Reply-To: <348305.patch.52e2e7027d90@nixpkgs.nixlore.dev>
References: <348305@nixpkgs.nixlore.dev> <348305.patch.52e2e7027d90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348305#discussion_r1798481342
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
> @@ -210,7 +210,8 @@ in
>        { description = "DHCP Client";
>  
>          wantedBy = [ "multi-user.target" ] ++ lib.optional (!hasDefaultGatewaySet) "network-online.target";
> -        wants = [ "network.target" ];
> +        wants = [ "network.target" ] ++ lib.optional useResolvConf "resolvconf.service";
> +        after = lib.optional useResolvConf "resolvconf.service";

These shouldn't need to be optional since `resolvconf.service` just won't exist if disabled.
