From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewall-nftables: allow adding additional rules to the rpfilter chain
Date: Sun, 21 Apr 2024 21:30:25 +0000
Message-ID: <301514.rc1573923603@nixpkgs.nixlore.dev>
In-Reply-To: <301514.patch.1eb26d414032@nixpkgs.nixlore.dev>
References: <301514@nixpkgs.nixlore.dev> <301514.patch.1eb26d414032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301514#discussion_r1573923603
X-GitHub-Login: Ma27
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

`lib.mdDoc` is deprecated and the warning lets the manual build fail: https://github.com/NixOS/nixpkgs/pull/305842
