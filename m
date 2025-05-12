From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Mon, 12 May 2025 07:03:19 +0000
Message-ID: <398587.rc2083965306@nixpkgs.nixlore.dev>
In-Reply-To: <398587.rc2083883799@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.rc2083883799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2083965306
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall-firewalld.nix b/nixos/modules/services/networking/firewall-firewalld.nix

Judging from the current iptables and nftables backend (for current behaviors),
- `allowPing` should be able to be implemented via a combination of `icmp-block-inversion` and `icmp-block` in `nixos-fw-default`
- `checkReversePath` is not so straightforward: For IPv4 packets firewalld uses configuration from sysctl, so we can use `boot.kernel.sysctl`, but for IPv6 packets we need to configure firewalld directly.
- as for per interface `allowed(TCP|UDP)Port(s|Ranges)`, firewalld doesn't support per-interface configurations, only per-zone, and we could create a zone file for each interface, but it may not be perfect as firewalld has a length limitation of 17 bytes on zone name, so if the interface name is long we will have to truncate.

I think we can:
- Support `allowPing` and `checkReversePath`
- Not support per interface configurations, instead encourage users to create zones directly.
