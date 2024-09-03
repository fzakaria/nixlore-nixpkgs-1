From: "nakato" <nakato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firewall: fix reverse path check failures with IPsec
Date: Tue, 03 Sep 2024 23:18:12 +0000
Message-ID: <310857.rc1742803641@nixpkgs.nixlore.dev>
In-Reply-To: <310857.rc1628284585@nixpkgs.nixlore.dev>
References: <310857@nixpkgs.nixlore.dev> <310857.rc1628284585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310857#discussion_r1742803641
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

> Also, this rule is not "extremely opaque", I'm pretty sure other distributions have similar rules.

What is required to be enabled in the kernel is extremely opaque.  I never called the rule opaque.

> Since IPsec support is enabled by default in the kernel

It's not.  It's enabled by the default kernel building with support for everything through `autoModules`.

> I think it's reasonable that the default firewall rules shouldn't be breaking it in subtle ways.

Custom kernels should work with base configuration without needing to enable some undocumented config options.  There is no discoverability of why the ipsec rule fails.  No help-text in kconfig, grepping for ipsec across the whole kernel source tree turns up nothing.

And when nftables fails to start, it breaks by subtly deciding to forward all traffic instead of dropping all but the allowed traffic as configured, or dropping everything, because it fails open.

> I think it's reasonable that the default firewall rules shouldn't be breaking it in subtle ways.

Not having ipsec enabled should also not break in a way where you have to roll your own firewall, there is no way to disable this one rule, and it is included here for something else to work that is configured elsewhere.

None of the default configs in `arch/arm64/configs` have XFRM enabled.  Only 4 of the 75 in arm, and those are device specific ones not default.  This means it's very difficult to get this right when configuring the kernel as the NFT toggle is missing.

> If a kernel module is not available the failure should be upon loading the rules.

The kernel module is available, it doesn't have optional features compiled in.

---

I really do not think this should be here by default.  If it does stay though, then the required kernel config need to be explicitly enabled by including it in `pkgs/os-specific/linux/kernel/common-config.nix`.
