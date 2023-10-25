From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nftables firewall blocks requests to dnsmasq DHCP
Date: Wed, 25 Oct 2023 15:22:12 +0000
Message-ID: <263359.c1779524752@nixpkgs.nixlore.dev>
In-Reply-To: <263359@nixpkgs.nixlore.dev>
References: <263359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263359#issuecomment-1779524752
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how it worked with iptables before

What's possible is to add extra trusted interfaces at runtime via a set, but im not sure if thats the best solution

If its possible and the software affected already does nftables rules management it could accept the packets before the nixos nftables rules reject it

(which would also mean changing the priority of the nixos-fw table hooks to be after the default priority for each hook)
