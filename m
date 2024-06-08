From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-generate-config: generate networkd profiles; networking: disable useDHCP by default
Date: Sat, 08 Jun 2024 18:59:00 +0000
Message-ID: <287105.rc1632090616@nixpkgs.nixlore.dev>
In-Reply-To: <287105.patch.6c0ddb0bd2dc@nixpkgs.nixlore.dev>
References: <287105@nixpkgs.nixlore.dev> <287105.patch.6c0ddb0bd2dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287105#discussion_r1632090616
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -609,23 +609,38 @@ sub multiLineList {
> [...]
> +      };
> +      "99-autoconfig-wlan" = {
> +        matchConfig.Type = [ "wlan" ];
> +        networkConfig = {
> +          DHCP = "ipv4";
> +          IPv6AcceptRA = true;
> +        };
> +        linkConfig.RequiredForOnline = "no";

This should be removed I think?  Scripted networking actually respects `network-online.target`  as  `dhcpcd.service` is only ready after the first DHCP lease is received.  So we also want `network-online.target` to work keep working when we transition to networkd.
