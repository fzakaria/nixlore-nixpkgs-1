From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: network.target depends on netdev service directly
Date: Wed, 23 Jul 2025 17:01:48 +0000
Message-ID: <421010.c3109435974@nixpkgs.nixlore.dev>
In-Reply-To: <421010@nixpkgs.nixlore.dev>
References: <421010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421010#issuecomment-3109435974
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I justed tested this on my router on top of https://github.com/NixOS/nixpkgs/pull/417150. I switched configuration online, rebooted, and tried restarting the network-setup service: everything seems to be ok.

The netdevs are part of the network.target, expected:
```
$ systemctl list-dependencies network.target
network.target
● ├─botnet-netdev.service
● ├─guest-netdev.service
● ├─home-netdev.service
● ├─network-addresses-botnet.service
● ├─network-addresses-eth0.service
● ├─network-addresses-eth1.service
● ├─network-addresses-eth2.service
● ├─network-addresses-eth3.service
● ├─network-addresses-eth4.service
● ├─network-addresses-guest.service
● ├─network-addresses-home.service
● ├─network-addresses-jool.service
● ├─network-addresses-trunk-botnet.service
● ├─network-addresses-trunk-guest.service
● ├─network-addresses-trunk-home.service
● ├─network-addresses-trunk.service
● ├─network-addresses-wan4.service
● ├─network-addresses-wan6.service
● ├─trunk-botnet-netdev.service
● ├─trunk-guest-netdev.service
● ├─trunk-home-netdev.service
● ├─trunk-netdev.service
● ├─wan4-netdev.service
● └─wan6-netdev.service
```
