From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firewall: fix reverse path check failures with IPsec
Date: Wed, 05 Jun 2024 18:51:51 +0000
Message-ID: <310857.rc1628284585@nixpkgs.nixlore.dev>
In-Reply-To: <310857.patch.3c12ef3f219c@nixpkgs.nixlore.dev>
References: <310857@nixpkgs.nixlore.dev> <310857.patch.3c12ef3f219c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310857#discussion_r1628284585
X-GitHub-Login: mkg20001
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

if it's possible to make this work similarly with some workarrounds like the current nftables validation that would be preferred
