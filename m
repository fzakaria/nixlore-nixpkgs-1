From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resolvconf: use correct output files when used with dnsmasq
Date: Thu, 17 Oct 2024 17:14:10 +0000
Message-ID: <349320.rc1805136851@nixpkgs.nixlore.dev>
In-Reply-To: <349320.patch.403604ca66e8@nixpkgs.nixlore.dev>
References: <349320@nixpkgs.nixlore.dev> <349320.patch.403604ca66e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349320#discussion_r1805136851
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/resolvconf.nix b/nixos/modules/config/resolvconf.nix
> @@ -114,6 +114,14 @@ in
>          '';
>        };
>  
> +      subscriberFiles = lib.mkOption {
> +        type = lib.types.listOf lib.types.path;
> +        default = [];
> +        description = ''
> +          Files written by resolvconf updates

I would add `internal = true`, since it's only used to inform the dhcpcd module about these files.
