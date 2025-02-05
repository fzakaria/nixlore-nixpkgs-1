From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nftables firewall blocks requests to dnsmasq DHCP
Date: Wed, 05 Feb 2025 17:57:00 +0000
Message-ID: <263359.c2637640570@nixpkgs.nixlore.dev>
In-Reply-To: <263359@nixpkgs.nixlore.dev>
References: <263359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263359#issuecomment-2637640570
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like the same change also broke NetworkManager Wi-Fi hotspot. Without DHCP port open on firewall, my Android phone will get stuck on “Obtaining IP address” and without DNS, it will report not being connected to the Internet.
> 
> Not sure if it is good idea to enable the ports on the `wlp2s0` interface used for hotspot, as the same interface is other times used for connecting to public Wi-Fi networks.

Enabling the wifi hotspot (via gnome network settings for example) does cause a few rules to be inserted into the nft rulesets:

```
table ip nm-shared-wlp0s20f3 {
	chain nat_postrouting {
		type nat hook postrouting priority srcnat; policy accept;
		ip saddr 10.42.0.0/24 ip daddr != 10.42.0.0/24 masquerade
	}

	chain filter_forward {
		type filter hook forward priority filter; policy accept;
		ip daddr 10.42.0.0/24 oifname "wlp0s20f3" ct state { established, related } accept
		ip saddr 10.42.0.0/24 iifname "wlp0s20f3" accept
		iifname "wlp0s20f3" oifname "wlp0s20f3" accept
		iifname "wlp0s20f3" reject
		oifname "wlp0s20f3" reject
	}
}
```

It looks like it's missing rules to allow DHCP and DNS requests hitting the hotspot itself.

I manually inserted them into the nixos-fw chain, and got it to work:

```
nft insert rule filter nixos-fw iifname wlp0s20f3  udp dport 67 accept
nft insert rule filter nixos-fw iifname wlp0s20f3  udp dport 53 accept
nft insert rule filter nixos-fw iifname wlp0s20f3  tcp dport 53 accept
```

I was a bit surprised seeing NetworkManager only adding the table, but not the input rules. Then I digged a bit deeper and found https://bbs.archlinux.org/viewtopic.php?pid=2077217#p2077217.

So it looks like this is an issue with the way nftables currently work, and the interaction with default deny firewalls policies.
