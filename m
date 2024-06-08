From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-generate-config: generate networkd profiles; networking: disable useDHCP by default
Date: Sat, 08 Jun 2024 18:54:42 +0000
Message-ID: <287105.rc1632090090@nixpkgs.nixlore.dev>
In-Reply-To: <287105.patch.6c0ddb0bd2dc@nixpkgs.nixlore.dev>
References: <287105@nixpkgs.nixlore.dev> <287105.patch.6c0ddb0bd2dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287105#discussion_r1632090090
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -598,23 +598,39 @@ sub multiLineList {
> [...]
> +      # ever use its first match.
> +      "99-autoconfig-ether" = {
> +        matchConfig.Type = [
> +          "ether"
> +        ];
> +        networkConfig = {
> +          DHCP = "ipv4";
> +          IPv6AcceptRA = true;

`IPv6AcceptRA`  already defaults to being enabled:

> The default is to disable RA reception for bridge devices or when IP forwarding is enabled, and to enable it otherwise. Cannot be enabled on devices aggregated in a bond device or when link-local addressing is disabled.
