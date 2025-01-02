From: "JustTNE" <JustTNE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Proposal for changes to NAT.
Date: Thu, 02 Jan 2025 03:11:50 +0000
Message-ID: <279629.c2567248728@nixpkgs.nixlore.dev>
In-Reply-To: <279629@nixpkgs.nixlore.dev>
References: <279629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279629#issuecomment-2567248728
X-GitHub-Login: JustTNE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @JustTNE According to your knowledge, is the current iptables implementation tight against L2-enabled attacks?

I do admit it's been quite a while since I've thought about this since the PR is unfortunately so old.
To my knowledge, it is only possible to bypass the NAT if
1. Your network is L2 insecure (you have other untrusted machines in your L2).

**AND**

2. You have nftables' filterForward off/are not using `iptables -P FORWARD DROP` on iptables. The change in my PR allowed the iptables side of the equation to also use something like filterForward manually with the command mentioned. The Nftables implementation already supported this. I'll circle back to this in a later part of this comment.

The text explaining this is present in the `networking.nat.enable` description as well:
`Whether to enable Network Address Translation (NAT). A properly configured firewall or a trusted L2 on all network interfaces is required to prevent unauthorized access to the internal network.`

> Does this explain why No 1. was only addressed for iptables? Is there a way to fix this?

To my knowledge, I was simply not familiar with a way to run an equivalent command to `iptables -P FORWARD DROP` on nftables I think. I'm not 100% on this, though, given how long ago this was by now. Rest assured, if you are using [networking.firewall.filterForward](https://search.nixos.org/options?channel=24.11&from=0&size=50&sort=relevance&type=packages&query=filterforward) on nftables, you should be secure, since the tests do apply in that case.

> It did add a new chain nixos-filter-forward to accept NATed traffic but didn't set FORWARD policy to DROP.

This is correct. Due to the already rampant scope creep, that was definitely out of scope for my PR. This is the configuration necessary that is mentioned in: `A properly configured firewall or a trusted L2 on all network interfaces is required to prevent unauthorized access to the internal network.`

> Add networking.firewall.filterForward support in firewall-iptables.nix

This is an excellent idea and should be implemented. This would be a good first time pull request for someone here who is interested. It should be about a 3 line change in `nat-iptables.nix`. 

> Enable filterForward by default when nat is enabled

I agree this is a good idea, but it should probably be a separate pull request because it is bound to affect at least one existing setup that may rely on this being off by default.
