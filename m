From: "nalves599" <nalves599@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keepalived: add openFirewall option
Date: Wed, 29 Nov 2023 16:39:53 +0000
Message-ID: <270467.rc1409580606@nixpkgs.nixlore.dev>
In-Reply-To: <270467.rc1409337437@nixpkgs.nixlore.dev>
References: <270467@nixpkgs.nixlore.dev> <270467.rc1409337437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270467#discussion_r1409580606
X-GitHub-Login: nalves599
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/keepalived/default.nix b/nixos/modules/services/networking/keepalived/default.nix
> @@ -282,6 +290,15 @@ in
> [...]
>  
> +    networking.firewall.extraCommands = lib.mkIf cfg.openFirewall ''
> +      # Allow VRRP and AH packets
> +      iptables -A nixos-fw -p vrrp -j ACCEPT
> +      iptables -A nixos-fw -p ah -j ACCEPT
> +
> +      ip6tables -A nixos-fw -p vrrp -j ACCEPT
> +      ip6tables -A nixos-fw -p ah -j ACCEPT

Thank you for the feedback! Fixed here 739da3c
