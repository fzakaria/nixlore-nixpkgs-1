From: "Saiv46" <Saiv46@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zapret: added nftables support
Date: Fri, 03 Jul 2026 17:17:11 +0000
Message-ID: <364313.rc3521175957@nixpkgs.nixlore.dev>
In-Reply-To: <364313.rc3412531061@nixpkgs.nixlore.dev>
References: <364313@nixpkgs.nixlore.dev> <364313.rc3412531061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364313#discussion_r3521175957
X-GitHub-Login: Saiv46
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

Thank you!
