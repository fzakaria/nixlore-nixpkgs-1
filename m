From: "nalves599" <nalves599@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keepalived: add openFirewall option
Date: Sat, 02 Dec 2023 22:42:55 +0000
Message-ID: <270467.rc1412889383@nixpkgs.nixlore.dev>
In-Reply-To: <270467.rc1412887311@nixpkgs.nixlore.dev>
References: <270467@nixpkgs.nixlore.dev> <270467.rc1412887311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270467#discussion_r1412889383
X-GitHub-Login: nalves599
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/keepalived/default.nix b/nixos/modules/services/networking/keepalived/default.nix
> @@ -282,6 +290,18 @@ in
> [...]
> +      ip46tables -A nixos-fw -p ah -m comment --comment "services.keepalived.openFirewall" -j ACCEPT
> +    '';
> +
> +    networking.firewall.extraStopCommands = lib.mkIf cfg.openFirewall ''
> +      # Allow VRRP and AH packets
> +      ip46tables -D nixos-fw -p vrrp -m comment --comment "services.keepalived.openFirewall" -j ACCEPT
> +      ip46tables -D nixos-fw -p ah -m comment --comment "services.keepalived.openFirewall" -j ACCEPT
> +    '';

Changed 👍🏽
