From: "nakato" <nakato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firewall: fix reverse path check failures with IPsec
Date: Tue, 03 Sep 2024 08:04:36 +0000
Message-ID: <310857.rc1741613947@nixpkgs.nixlore.dev>
In-Reply-To: <310857.rc1628284585@nixpkgs.nixlore.dev>
References: <310857@nixpkgs.nixlore.dev> <310857.rc1628284585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310857#discussion_r1741613947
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

Yes, custom kernel.

The all-module kernel takes 16 hours on the most performant aarch64 hardware I own and much, much longer if anyone attempts it on the target hardware, so I only enable what I reasonably expect will be needed for its use case, and ipsec was not on that list, though it is a router, so maybe it should be; though that wouldn't be the case for other hardware like smaller SBCs.

I am slightly curious, why add this by default instead of having the ipsec configuration add it to *extraReversePathFilterRules* when ipsec is in use?
