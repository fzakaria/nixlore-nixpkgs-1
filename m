From: "nakato" <nakato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firewall: fix reverse path check failures with IPsec
Date: Wed, 04 Sep 2024 00:16:35 +0000
Message-ID: <310857.rc1742834236@nixpkgs.nixlore.dev>
In-Reply-To: <310857.rc1628284585@nixpkgs.nixlore.dev>
References: <310857@nixpkgs.nixlore.dev> <310857.rc1628284585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310857#discussion_r1742834236
X-GitHub-Login: nakato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall-nftables.nix b/nixos/modules/services/networking/firewall-nftables.nix
> @@ -82,13 +82,19 @@ in
>        }
>      ];
>  
> +    networking.nftables.preCheckRuleset = ''
> +      # can't validate IPsec rules
> +      sed '/meta ipsec/d' -i ruleset.conf

Actually, with the implication of the failed load in mind, should this be considered a security issue?

1. If the kernel is built with `autoModules = false`, the required configuration to load the firewall will not exist unless the user has explicitly searched for and enabled XFRM kernel configuration.
  * Previous behaviour, due to common-config, is that the firewall works due to the requirements being pulled in through `common-config.nix`
  * https://github.com/NixOS/nixpkgs/blob/344e3016dc155ac5ca981d628948ef994bec9921/pkgs/os-specific/linux/kernel/common-config.nix#L289-L301

2. Configuration switches
   - Upon a live configuration switch, the new rules fail to load and the old rules stay in place.  Unless you catch the nftables.service error you won't know of the failure.  Upon reboot there will be no firewall, services will be accessible to the internet, if forwarding is enabled all traffic will pass.
   - Configuration switch with "nixos-rebuild boot", there will be no warning, the machine will boot, and there will be no firewall, services will be accessible to the internet, if forwarding is enabled all traffic will pass.

3. Implications:
  * Users services bound on `0.0.0.0` or `::1` or services that do not support listen address configuration may now be exposed to the greater internet.
  * If the impacted device is a router it will now pass traffic unimpeded between the internet and the internal zone.  This is especially true for IPv6 traffic as it doesn't need NAT.
    * Not all internal devices can run their own firewall, such as printers, IoT devices, etc.

Explicit ping @mkg20001 due to the question at hand here around this being a potential security regression.

I'm not sure how to use the platforms listed in https://github.com/NixOS/nixpkgs/blob/344e3016dc155ac5ca981d628948ef994bec9921/lib/systems/platforms.nix , but as far as I can tell, nftables will be broken on the following now:
* pc_simplekernel
* pogoplug4
* sheevaplug
* zero-gravitas
* zero-sugar
* utilite
* guruplug
* beaglebone
* fuloong2f_n32

I've also found other repositories doing kernel builds with `autoModules = false` via github search.

https://github.com/search?q=autoModules+%3D+false++language%3ANix+&type=code

For example, this repository is active with the last commit being 5 days ago, https://github.com/anduril/jetpack-nixos/blob/17635c8913c2b9e61c0ec384cff5de389bbac4af/kernel/default.nix#L47, has actively enabled nftables modules and does not have XFRM modules enabled.

There's a couple in nixos-hardware too:
https://github.com/search?q=repo%3ANixOS%2Fnixos-hardware%20autoModules&type=code
