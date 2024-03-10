From: "folliehiyuki" <folliehiyuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nftables firewall blocks requests to dnsmasq DHCP
Date: Sun, 10 Mar 2024 15:21:33 +0000
Message-ID: <263359.c1987267279@nixpkgs.nixlore.dev>
In-Reply-To: <263359@nixpkgs.nixlore.dev>
References: <263359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263359#issuecomment-1987267279
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nftables allows wildcards for `iifname` and `oifname`, so you can do something like this in input chain: `iifname "virbr*" udp dport { 53, 67 } accept`.

Judging by the implementation at https://github.com/NixOS/nixpkgs/blob/3030f185ba6a4bf4f18b87f345f104e6a6961f34/nixos/modules/services/networking/firewall-nftables.nix#L125, I think we can just pass the expression into Nix configuration and it hopefully can work (I haven't tested yet):
```bash
  networking.firewall.interfaces."virbr*".allowedUDPPorts = [ 53 67 ];
```

Ref: https://manpages.debian.org/bullseye/nftables/nft.8.en.html#META_EXPRESSIONS
