From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firewall configuration within a network namespace
Date: Wed, 06 Aug 2025 18:27:10 +0000
Message-ID: <372414.c3161164734@nixpkgs.nixlore.dev>
In-Reply-To: <372414@nixpkgs.nixlore.dev>
References: <372414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372414#issuecomment-3161164734
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would still be worthwhile to implement a NixOS-native solution. For example `networking.namespaces.<name>`, with suboptions for nftables or iptables, which just creates a corresponding systemd service that sets up + tears down the namespace and runs the proper commands to setup the firewall.

The issue with ifstate is that usage can’t be incremental — if all I need is to create a separate network namespace for wireguard + a systemd service, I don’t want to change the system’s DHCP management.
