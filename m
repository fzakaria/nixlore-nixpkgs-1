From: "nakato" <nakato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firewall: fix reverse path check failures with IPsec
Date: Tue, 03 Sep 2024 10:29:55 +0000
Message-ID: <310857.rc1741823158@nixpkgs.nixlore.dev>
In-Reply-To: <310857.rc1628284585@nixpkgs.nixlore.dev>
References: <310857@nixpkgs.nixlore.dev> <310857.rc1628284585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310857#discussion_r1741823158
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

> but there may be other IPSec software not managed by a NixOS module.

They should get a nixos module.  They have to run as root or as a service anyways, so they shouldn't be unmanaged.

The extra configuration for ipsec to work in nftables that is extremely opaque shouldn't be required for the system to be functional.  The reverse path filtering doesn't require anything beyond very basic nftables support.

> Sadly nftables is designed badly enough that it can't parse rules for which the plugin is not loaded...

It's actually the kernel throwing an error back to userspace, and that's absolutely not bad design.  It has no idea if a rule being missing will make the setup insecure so it errors out.  To treat that failure as a fail open or fail closed is then up to the systems developer.  In the case of NixOS, it fails open.
