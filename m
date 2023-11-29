From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keepalived: add openFirewall option
Date: Wed, 29 Nov 2023 14:09:22 +0000
Message-ID: <270467.rc1409337437@nixpkgs.nixlore.dev>
In-Reply-To: <270467.patch.24d9151d1516@nixpkgs.nixlore.dev>
References: <270467@nixpkgs.nixlore.dev> <270467.patch.24d9151d1516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270467#discussion_r1409337437
X-GitHub-Login: emilylange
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

```suggestion
      ip46tables -A nixos-fw -p vrrp -m comment --comment "services.keepalived.openFirewall" -j ACCEPT
      ip46tables -A nixos-fw -p ah -m comment --comment "services.keepalived.openFirewall" -j ACCEPT
```
We have a `ip46tables` wrapper, that runs both `iptables` and `ip6tables`.

Additionally, I think a comment via `--comment` is more helpful here.
`services.prometheus.exporters.<name>.openFirewall` does the same[^1].

[^1]: https://github.com/NixOS/nixpkgs/blob/1382337b866618a7914d36afbc5014fc66404574/nixos/modules/services/monitoring/prometheus/exporters.nix#L226
