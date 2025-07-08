From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Tue, 08 Jul 2025 04:10:29 +0000
Message-ID: <398587.rc2191432512@nixpkgs.nixlore.dev>
In-Reply-To: <398587.patch.87882c1e3eb9@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.patch.87882c1e3eb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2191432512
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -82,6 +80,32 @@ in
> [...]
> +            "iptables";
> +        defaultText = lib.literalExpression ''
> +          if config.services.firewalld.enable then
> +            "firewalld"
> +          else if config.networking.nftables.enable then
> +            "nftables"
> +          else
> +            "iptables"

Do we need to `assert config.networking.nftables.enable -> cfg.backend != iptables`?
