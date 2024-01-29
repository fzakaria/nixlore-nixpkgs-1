From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: remove default systemd dependencies
Date: Mon, 29 Jan 2024 07:45:55 +0000
Message-ID: <284627.r1848007649@nixpkgs.nixlore.dev>
In-Reply-To: <284627@nixpkgs.nixlore.dev>
References: <284627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284627#pullrequestreview-1848007649
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This change seems very reasonable. Debian has a [helpful Wiki page](https://wiki.debian.org/Teams/pkg-systemd/rcSMigration) regarding that topic (see _Your service is needed to configure firewalls or network interfaces_).

Also, the commit brings the nftables firewall in line with the iptables `firewall.service` which also sets `DefaultDependencies = false`: https://github.com/NixOS/nixpkgs/blob/0e6d821272b9b492224c15446c810f67a9a3539d/nixos/modules/services/networking/firewall-iptables.nix#L321

Reviewed-by: veehaitch <veehaitch@users.noreply.github.com>
