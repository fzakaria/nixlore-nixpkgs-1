From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/systemd-resolved: add mDNS support option, open firewall
Date: Tue, 05 May 2026 07:40:09 +0000
Message-ID: <383973.c4377376040@nixpkgs.nixlore.dev>
In-Reply-To: <383973@nixpkgs.nixlore.dev>
References: <383973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383973#issuecomment-4377376040
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am thinking, would it make sense to separate the mdns resolver and mdns responder parts? Someone might want to run only one but not the other, in theory. Or, in principle, it should be possible to run different implementations for the two purposes.

Also note that it is not enough to just set `MulticastDNS=` in systemd-resolved config. It also needs to be enabled in the per-interface network config. NetworkManager does this by default, as far as I can tell (at least I didn’t have to do anything on my laptop), but, for networkd-managed systems, you’d need to add it to somewhere like https://github.com/NixOS/nixpkgs/blob/34af45f89cdc0a3d6185caa5bdd916f928d4d66b/nixos/modules/tasks/network-interfaces-systemd.nix#L60.
