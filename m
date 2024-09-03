From: "nakato" <nakato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firewall: fix reverse path check failures with IPsec
Date: Tue, 03 Sep 2024 07:17:28 +0000
Message-ID: <310857.rc1741550496@nixpkgs.nixlore.dev>
In-Reply-To: <310857.rc1628284585@nixpkgs.nixlore.dev>
References: <310857@nixpkgs.nixlore.dev> <310857.rc1628284585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310857#discussion_r1741550496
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

Ah, it's conditional in a module, not a module to itself.
*CONFIG_XFRM* must be set, which gets selected by *CONFIG_NFT_XFRM*, which is hidden behind *CONFIG_XFRM_USER*.  Clear as mud.

https://elixir.bootlin.com/linux/v6.10.7/source/net/netfilter/nft_meta.c#L515

I'm really glad you put those source references in the commit message, it helped a ton in finding that.

> I don't remember, but the rule have been excluded from the check. I'm not sure how that error is possible.

Error was not in the check, it was on actual rule load.
