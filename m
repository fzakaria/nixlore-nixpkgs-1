From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/networking: fix flaky scripted.dhcpSimple test
Date: Fri, 13 Dec 2024 04:44:56 +0000
Message-ID: <361834.c2540542541@nixpkgs.nixlore.dev>
In-Reply-To: <361834@nixpkgs.nixlore.dev>
References: <361834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361834#issuecomment-2540542541
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I may be reproducing something like this on bare metal (`24.11.20241205.4dc2fc4 (Vicuna)`). Unsure if it's the same issue, but dhcpcd does this and now I'm suspicious of this fix:

```
Dec 12 20:14:12 monomyth systemd[1]: Started DHCP Client.
Dec 12 20:14:12 monomyth dhcpcd[168047]: lan: probing for an IPv4LL address
Dec 12 20:14:14 monomyth dhcpcd[168047]: arp_announce1: Invalid argument
Dec 12 20:14:17 monomyth dhcpcd[168047]: backbone: using IPv4LL address 169.254.246.184
Dec 12 20:14:17 monomyth dhcpcd[168047]: backbone: adding route to 169.254.0.0/16
Dec 12 20:14:17 monomyth dhcpcd[168047]: backbone: adding default route
Dec 12 20:14:17 monomyth dhcpcd[168047]: lan: using IPv4LL address 169.254.246.184
Dec 12 20:14:17 monomyth dhcpcd[168047]: lan: adding route to 169.254.0.0/16
Dec 12 20:14:18 monomyth dhcpcd[168047]: backbone: deleting default route
```

I have two virtual interfaces configured using VLANs, `lan` and `backbone`. When I unplug and replug the ethernet cable, it suddenly starts working again.

Further, when dhcpcd renews, I get this:

```
Dec 12 20:14:09 monomyth dhcpcd[168047]: arp_probe1: Invalid argument
Dec 12 20:14:09 monomyth dhcpcd[168047]: arp_probe1: Invalid argument
Dec 12 20:14:10 monomyth dhcpcd[168047]: arp_probe1: Invalid argument
Dec 12 20:14:10 monomyth dhcpcd[168047]: arp_probe1: Invalid argument
Dec 12 20:14:11 monomyth dhcpcd[168047]: backbone: probing for an IPv4LL address
Dec 12 20:14:12 monomyth dhcpcd[168047]: arp_announce1: Invalid argument
Dec 12 20:14:12 monomyth dhcpcd[168047]: arp_announce1: Invalid argument
```

The sequencing here, ARP errors, and failure to get a DHCP address are making me wonder why this test got flaky.
