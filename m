From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-networkd: add PREF64 related options
Date: Mon, 10 Jun 2024 01:08:41 +0000
Message-ID: <318604.rc1632476582@nixpkgs.nixlore.dev>
In-Reply-To: <318604.rc1632429580@nixpkgs.nixlore.dev>
References: <318604@nixpkgs.nixlore.dev> <318604.rc1632429580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318604#discussion_r1632476582
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -2013,6 +2023,16 @@ let
>        '';
>      };
>  
> +    ipv6PREF64Prefixes = mkOption {
> +      default = [];
> +      example = [ { Prefix = "2001:db8::/96"; } ];

I don't mind either way, but we have a few other places in nixpkgs where NAT64-related things are being done, and we use the rfc3849 documentation prefix (albeit with varying prefix sizes) for those. I guess it's a matter of how the examples are interpreted, as an example of how a valid config looks, or as an example of a config that would be used in the real world. ~For consistency, I think keeping it as is is preferred.~ I'm mistaken, usage seems mixed. I'll change to the real-world example!
