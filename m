From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firewall: fix reverse path check failures with IPsec
Date: Wed, 04 Sep 2024 00:18:05 +0000
Message-ID: <310857.rc1742834970@nixpkgs.nixlore.dev>
In-Reply-To: <310857.rc1628284585@nixpkgs.nixlore.dev>
References: <310857@nixpkgs.nixlore.dev> <310857.rc1628284585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310857#discussion_r1742834970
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

> It's not. It's enabled by the default kernel building with support for everything through autoModules.

Does that matter? As an end-user, If download an ISO from nixos.org and install it I get a kernel that support IPSec. I would also not expect the firewall to break it.

> I really do not think this should be here by default. 

I understand and agree that this is adding a dependency on something that *shouldn't* be required, but unfortunately it is required to not make IPSec fail the reverse path check (which should never happen).

> If it does stay though, then the required kernel config need to be explicitly enabled by including it in pkgs/os-specific/linux/kernel/common-config.nix.

Ok, I didn't know it wasn't explicitely enabled. I guess it should be, given there are at least two IPSec modules in NixOS that depend on it.

Anyway, I don't maintain either NixOS firewall or kernels and I don't mean to impose myself.
So, feel free to revert this commit if you still disagree.
