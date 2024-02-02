From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: Fails to detect nftables firewall mode
Date: Fri, 02 Feb 2024 06:22:33 +0000
Message-ID: <285676.c1922966666@nixpkgs.nixlore.dev>
In-Reply-To: <285676@nixpkgs.nixlore.dev>
References: <285676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285676#issuecomment-1922966666
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should not set TS_DEBUG envvars in normal configuration, like they name suggests they are debug settings whose meaning can change (or break) at any time.

From the source code of the logic that picked the behavior, tailscale's nftables mode is currently experimental and not enabled by default except one corner case. I don't think we should enable experimental code by default for nixos users.

The names "iptables mode" and "nftables mode" may also be misleading from the outside: it doesn't mean that it uses the iptables kernel facility, just that it shells out to the `iptables` binary. If you enable nftables, the `iptables` binary _should_ be switching to the iptables-nft implementation, which translates the iptables invocations into nftables rules on the backend. So, the fact that the logs say "choosing iptables" doesn't mean nftables is not being used, just that tailscale is configuring nftables by shelling out to a binary, instead of using a netlink socket.

If the nixos module isn't giving tailscaled access to the appropriate iptables derivation when networking.nftables is enabled, that's definitely a bug we should fix. Aside from the misleading log statement, are you seeing any issues with how things run? If so, what?
