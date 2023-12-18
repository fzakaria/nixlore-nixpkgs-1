From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-firewall-tool: add nftables support
Date: Mon, 18 Dec 2023 06:34:17 +0000
Message-ID: <275126.rc1429557286@nixpkgs.nixlore.dev>
In-Reply-To: <275126.rc1429529693@nixpkgs.nixlore.dev>
References: <275126@nixpkgs.nixlore.dev> <275126.rc1429529693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275126#discussion_r1429557286
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -6,6 +6,8 @@ let
>  
>    cfg = config.networking.firewall;
>  
> +  backend = if config.networking.nftables.enable then "nftables" else "iptables";
> +

Oh, we only have a boolean option `networking.nftables.enable` for firewall backends. Do you mean we add a new option to set the backend?
