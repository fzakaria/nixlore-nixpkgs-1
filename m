From: "stackcoder" <stackcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: Fails to detect nftables firewall mode
Date: Fri, 02 Feb 2024 17:33:23 +0000
Message-ID: <285676.c1924372073@nixpkgs.nixlore.dev>
In-Reply-To: <285676@nixpkgs.nixlore.dev>
References: <285676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285676#issuecomment-1924372073
X-GitHub-Login: stackcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I totally agree with not enabling experimental code by default! I have understood it like just use nftabels when available. However the used package description "This package is in very early stages(...)" does not does not assure much security.

I'm aware of these iptables to nftables fallback and can confirm the provided iptables derivation is working properly. On my system I've got these rule sets:

```console
[user@system:~]$ nft list tables 
table inet nixos-fw
table ip filter
table ip nat
table ip6 filter
table ip6 nat
```

So the obvious difference might be just insignificant chain names. ~~Beside broken IPv6 exit node support. Maybe this is more an issue within Tailscale itself than setup or configuration.~~

Update: Just noticed another IPv6 issue. If it is desired that the fallback is used, we can close the issue.
