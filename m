From: "gray-heron" <gray-heron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Proposal for changes to NAT.
Date: Fri, 13 Dec 2024 14:56:53 +0000
Message-ID: <279629.c2541638521@nixpkgs.nixlore.dev>
In-Reply-To: <279629@nixpkgs.nixlore.dev>
References: <279629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279629#issuecomment-2541638521
X-GitHub-Login: gray-heron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, sorry for missing your comment!

Yes, 2. and 3. were resolved. No 1. turns out to be "only" a problem if the attacker has L2 access to any of the NAT-enabled machine interfaces, which I'd argue is still a problem. Thankfully, #277016 appears to deny unrestricted forwarding, **but only when using iptables instead of nftables**. I've tested it, and couldn't find any hole.

@JustTNE According to your knowledge, is the current iptables implementation tight against L2-enabled attacks?
