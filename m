From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/firewall: fix reverse path check failures with IPsec"
Date: Thu, 05 Sep 2024 19:49:25 +0000
Message-ID: <339393.c2332514634@nixpkgs.nixlore.dev>
In-Reply-To: <339393@nixpkgs.nixlore.dev>
References: <339393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339393#issuecomment-2332514634
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the problem is that option is for nftables only. For iptables I think the only way is to use `networking.firewall.extraCommands` if `!config.networking.nftables.enable` and insert the rule in the right place along the chain. (dealing with two backends is pretty annoying).

Anyway, I'm looking right now into the kernel `features` thing, hopefully I can make it work.
