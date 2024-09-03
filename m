From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firewall: fix reverse path check failures with IPsec
Date: Tue, 03 Sep 2024 08:22:57 +0000
Message-ID: <310857.rc1741641095@nixpkgs.nixlore.dev>
In-Reply-To: <310857.rc1628284585@nixpkgs.nixlore.dev>
References: <310857@nixpkgs.nixlore.dev> <310857.rc1628284585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310857#discussion_r1741641095
X-GitHub-Login: rnhmjoj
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

I think the rule should be there by default because the reverse path check is on by default and it's not smart enough to figure IPSec should not be messed with. As you say, we could add it only if (libreswan, strongswan, etc.) are enabled, but there may be other IPSec software not managed by a NixOS module. 

This is important enough because figuring out your tunnel doesn't work because of the reverse path check is far from trivial. Sadly nftables is designed badly enough that it can't parse rules for which the plugin is not loaded...
