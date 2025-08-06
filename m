From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firewall configuration within a network namespace
Date: Wed, 06 Aug 2025 20:19:41 +0000
Message-ID: <372414.c3161479238@nixpkgs.nixlore.dev>
In-Reply-To: <372414@nixpkgs.nixlore.dev>
References: <372414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372414#issuecomment-3161479238
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it would still be worthwhile to implement a NixOS-native solution. For example `networking.namespaces.<name>`, with suboptions for nftables or iptables, which just creates a corresponding systemd service that sets up + tears down the namespace and runs the proper commands to setup the firewall.
>
> The issue with ifstate is that usage can’t be incremental — if all I need is to create a separate network namespace for wireguard + a systemd service, I don’t want to change the system’s DHCP management.

I just mentioned ifstate, to give people an idea how a network namespace could be created. I agree, that depending on the network implementation (scripted, systemd-networkd, network manager) namespaces should be created via a service
