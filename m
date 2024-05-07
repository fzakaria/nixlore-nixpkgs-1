From: "xieve" <xieve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/samba-wsdd: openFirewall option does not allow multicast traffic
Date: Tue, 07 May 2024 20:13:04 +0000
Message-ID: <309910.c2099221766@nixpkgs.nixlore.dev>
In-Reply-To: <309910@nixpkgs.nixlore.dev>
References: <309910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309910#issuecomment-2099221766
X-GitHub-Login: xieve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Working this variant?:
> 
> ```
> networking.firewall.extraCommands = ''
>   iptables -s 239.255.255.250 -j nixos-fw-accept
> '';
> ```
> 
> Information from https://github.com/christgau/wsdd#firewall-setup

Oh, I just realized my iptables commands are complete bogus. The reason this works anyway is that firewall.service will fail silently and just not start lol. Here's a config that actually works:
```nix
networking.firewall.extraCommands = ''
  iptables -A nixos-fw -p udp -m conntrack --ctstate NEW -m pkttype --pkt-type multicast -d 239.255.255.250 -j nixos-fw-accept
  ip6tables -A nixos-fw -p udp -m conntrack --ctstate NEW -m pkttype --pkt-type multicast -d ff02::c -j nixos-fw-accept
'';
```
I'm still improving on this at the moment. IPv4 is not really working.
