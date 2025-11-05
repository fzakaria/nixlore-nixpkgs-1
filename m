From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nftables firewall blocks requests to dnsmasq DHCP
Date: Wed, 05 Nov 2025 18:57:17 +0000
Message-ID: <263359.c3492838297@nixpkgs.nixlore.dev>
In-Reply-To: <263359@nixpkgs.nixlore.dev>
References: <263359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263359#issuecomment-3492838297
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You may use the `networking.firewall.extraInputRules` option like this:
> 
> ```
> networking.firewall.extraInputRules = ''
>   iifname { "lxdbr0", "virbr0" } meta l4proto { tcp, udp } th dport 53 accept comment "DNS"
>   iifname { "lxdbr0", "virbr0" } meta nfproto ipv4 udp dport 67 accept comment "DHCP server"
> '';
> ```

Thank you so much!
