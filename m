From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zapret: added nftables support
Date: Mon, 15 Jun 2026 09:51:01 +0000
Message-ID: <364313.rc3412531061@nixpkgs.nixlore.dev>
In-Reply-To: <364313.patch.977f4abae0a7@nixpkgs.nixlore.dev>
References: <364313@nixpkgs.nixlore.dev> <364313.patch.977f4abae0a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364313#discussion_r3412531061
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zapret.nix b/nixos/modules/services/networking/zapret.nix
> @@ -191,25 +191,52 @@ in
> [...]
> +                    type filter hook postrouting priority mangle;
> +                    tcp dport 443 ct original packets 1-6 meta mark and 0x40000000 != 0x40000000 counter queue num ${qnum} bypass
> +                ''
> +                + lib.optionalString (cfg.httpSupport) ''
> +                  tcp dport 80 ${httpParams} meta mark and 0x40000000 != 0x40000000 counter queue num ${qnum} bypass
> +                ''
> +                + lib.optionalString (cfg.udpSupport) ''
> +                  udp dport { ${udpPorts} } meta mark and 0x40000000 != 0x40000000 counter queue num ${qnum} bypass

The syntax of port ranges in nftables is different from that in iptables. iptables use `:` ("50000:50099" see the doc of services.zapret.udpPorts) while nftables use `-` ("50000-50099").
