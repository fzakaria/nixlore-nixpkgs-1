From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Proposal for changes to NAT.
Date: Tue, 17 Dec 2024 17:59:56 +0000
Message-ID: <279629.c2549207669@nixpkgs.nixlore.dev>
In-Reply-To: <279629@nixpkgs.nixlore.dev>
References: <279629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279629#issuecomment-2549207669
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thankfully, #277016 appears to deny unrestricted forwarding, **but only when using iptables instead of nftables**.

As far as I can see, #277016 did not address No. 1. It did add a new chain `nixos-filter-forward` to accept NATed traffic but didn't set FORWARD policy to DROP.

To address No. 1, we could:
- Add `networking.firewall.filterForward` support in firewall-iptables.nix
- Enable filterForward by default when nat is enabled
