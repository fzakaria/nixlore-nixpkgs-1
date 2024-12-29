From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/azure: move image-specific configs from azure-common to azure-image, fix console output
Date: Sun, 29 Dec 2024 11:12:05 +0000
Message-ID: <359365.c2564689870@nixpkgs.nixlore.dev>
In-Reply-To: <359365@nixpkgs.nixlore.dev>
References: <359365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359365#issuecomment-2564689870
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just some nitpicking :D Thank you for your awesome work! Some maybe out-of-scope suggestions:
> 
> I think `networking.useNetworkd` needs `lib.mkDefault true`, because not setting one throws a warning:
> 
> ```
> evaluation warning: The combination of `systemd.network.enable = true`, `networking.useDHCP = true` and `networking.useNetworkd = false` can cause both networkd and dhcpcd to manage the same interfaces. This can lead to loss of networking. It is recommended you choose only one of networkd (by also enabling `networking.useNetworkd`) or scripting (by disabling `systemd.network.enable`)
> ```
> 
> I also consider making `virtualisation.azure.acceleratedNetworking` true by default, it doesn't seem to break things: https://learn.microsoft.com/en-us/azure/virtual-network/accelerated-networking-overview?tabs=redhat#limitations-and-constraints

For `networking.useNetworkd`, the module did not force it to `true` because I found waagent also works well with NetworkManager, so I'd prefer to leave this option to end-user. I did a quick search and did not see any azure modules setting `systemd.network.enable = true;` by default, but please let me know if I've missed anything.

And for making `virtualisation.azure.acceleratedNetworking` true by default, this is a good point, but I think we can do that in future PRs (after this change reaches more audience for testing).

And thank you for your awesome suggestions on code improvement, I have applied them in the latest commit.
