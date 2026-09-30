From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zapret: added nftables support
Date: Wed, 30 Sep 2026 08:26:51 +0000
Message-ID: <364313.rc4142468507@nixpkgs.nixlore.dev>
In-Reply-To: <364313.patch.977f4abae0a7@nixpkgs.nixlore.dev>
References: <364313@nixpkgs.nixlore.dev> <364313.patch.977f4abae0a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364313#discussion_r4142468507
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zapret.nix b/nixos/modules/services/networking/zapret.nix
> @@ -191,25 +191,52 @@ in
> [...]
> +              ''
> +                ip46tables -t mangle -I POSTROUTING -p tcp --dport 443 -m connbytes --connbytes-dir=original --connbytes-mode=packets --connbytes 1:6 -m mark ! --mark 0x40000000/0x40000000 -j NFQUEUE --queue-num ${qnum} --queue-bypass
> +              ''
> +              + lib.optionalString (cfg.httpSupport) ''
> +                ip46tables -t mangle -I POSTROUTING -p tcp --dport 80 ${httpParams} -m mark ! --mark 0x40000000/0x40000000 -j NFQUEUE --queue-num ${qnum} --queue-bypass
> +              ''
> +              + lib.optionalString (cfg.udpSupport) ''
> +                ip46tables -t mangle -A POSTROUTING -p udp -m multiport --dports ${udpPorts} -m mark ! --mark 0x40000000/0x40000000 -j NFQUEUE --queue-num ${qnum} --queue-bypass

```suggestion
                ip46tables -t mangle -A POSTROUTING -p udp -m multiport --dports ${lib.concatStringsSep "," cfg.udpPorts} -m mark ! --mark 0x40000000/0x40000000 -j NFQUEUE --queue-num ${qnum} --queue-bypass
```
The shared `udpPorts` now carries nftables' `-` ranges, which iptables rejects (``invalid port/service `50000-50099' specified``). This keeps master's `:` form for iptables.
