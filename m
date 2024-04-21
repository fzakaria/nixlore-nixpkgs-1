From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewall-nftables: allow adding additional rules to the rpfilter chain
Date: Sun, 21 Apr 2024 22:03:50 +0000
Message-ID: <301514.rc1573931979@nixpkgs.nixlore.dev>
In-Reply-To: <301514.rc1573923603@nixpkgs.nixlore.dev>
References: <301514@nixpkgs.nixlore.dev> <301514.rc1573923603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301514#discussion_r1573931979
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall-nftables.nix b/nixos/modules/services/networking/firewall-nftables.nix
> @@ -45,6 +45,18 @@ in
> [...]
>          '';
>        };
> +
> +      extraReversePathFilterRules = mkOption {
> +        type = types.lines;
> +        default = "";
> +        example = "fib daddr . mark . iif type local accept";
> +        description = lib.mdDoc ''

Right, I knew that, but I must've missed this when copying or such, this was from before the PR removing mdDoc was merged. 
~~I'll make a follow-up PR to remove it.~~

Edit: I see that you already did, thanks!
