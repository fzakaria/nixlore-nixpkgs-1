From: "nakato" <nakato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firewall: fix reverse path check failures with IPsec
Date: Tue, 03 Sep 2024 04:26:46 +0000
Message-ID: <310857.rc1741409201@nixpkgs.nixlore.dev>
In-Reply-To: <310857.rc1628284585@nixpkgs.nixlore.dev>
References: <310857@nixpkgs.nixlore.dev> <310857.rc1628284585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310857#discussion_r1741409201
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

@rnhmjoj What kernel module does this rely on?

```
shd5j444d36l1sc4wziflq6m2aj8y0k3-nftables-rules[778]: /nix/store/shd5j444d36l1sc4wziflq6m2aj8y0k3-nftables-rules:11:3-12: Error: Could not process rule: Operation not supported
shd5j444d36l1sc4wziflq6m2aj8y0k3-nftables-rules[778]:   meta ipsec exists accept comment "decrypted packets from an IPsec VPN"
shd5j444d36l1sc4wziflq6m2aj8y0k3-nftables-rules[778]:   ^^^^^^^^^^
```
