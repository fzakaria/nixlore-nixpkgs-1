From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firewall: fix reverse path check failures with IPsec
Date: Tue, 03 Sep 2024 12:46:02 +0000
Message-ID: <310857.rc1742000839@nixpkgs.nixlore.dev>
In-Reply-To: <310857.rc1628284585@nixpkgs.nixlore.dev>
References: <310857@nixpkgs.nixlore.dev> <310857.rc1628284585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310857#discussion_r1742000839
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

> The extra configuration for ipsec to work in nftables that is extremely opaque shouldn't be required for the system to be functional. 

What's required for a system to be functional is pretty arbitrary: for example, by default NixOS installs a bunch of fonts, icons and even sound clips. I don't care about any of that, but desktop users do.

Since IPsec support is enabled by default in the kernel, I think it's reasonable that the default firewall rules shouldn't be breaking it in subtle ways. Also, this rule is not "extremely opaque", I'm pretty sure other distributions have similar rules.

> It's actually the kernel throwing an error back to userspace, and that's absolutely not bad design. It has no idea if a rule being missing will make the setup insecure so it errors out.

IMHO It's a bad design becase to check the configuration you have to talk to the kernel as root and validity depends on the kernel configuration. It could have been avoided by defining all syntax directly in the userspace nftables library. If a kernel module is not available the failure should be upon loading the rules.
