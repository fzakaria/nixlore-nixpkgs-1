From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Sat, 20 Sep 2025 01:02:42 +0000
Message-ID: <398587.c3314329898@nixpkgs.nixlore.dev>
In-Reply-To: <398587@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#issuecomment-3314329898
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something interesting has started happening... After a few hours with my PC powered on, it stops resolving DNS queries. It's happened twice since I've added this PR to my config.

I'm using `systemd-resolve` for DNS resolution, and I have DNS-over-TLS configured. The issue goes away when I restart `systemd-resolve`. This wasn't happening with the `iptables` backend, and I don't know if this is caused by `firewalld` or because of the `nftables` backend itself...

EDIT: I think it could be `tailscaled`, but I'll have to wait until this happens again to confirm that hypothesis.
