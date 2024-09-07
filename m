From: "nakato" <nakato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/firewall: fix reverse path check failures with IPsec"
Date: Sat, 07 Sep 2024 10:39:25 +0000
Message-ID: <339393.c2335147709@nixpkgs.nixlore.dev>
In-Reply-To: <339393@nixpkgs.nixlore.dev>
References: <339393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339393#issuecomment-2335147709
X-GitHub-Login: nakato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > There is not a kernel module to load that will tell you if there is support for that rule or not in nftables.
> 
> Yes? `NETFILTER_XT_MATCH_POLICY` for iptables 

I haven't dug into the iptables code.

> `NFT_XFRM` for nftables.

That toggles an *ifdef* inside a module, it doesn't create a module itself, so the presence of the module does not indicate support.
