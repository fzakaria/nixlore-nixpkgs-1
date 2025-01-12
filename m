From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/azure: move image-specific configs from azure-common to azure-image, fix console output
Date: Sun, 12 Jan 2025 03:50:03 +0000
Message-ID: <359365.c2585573393@nixpkgs.nixlore.dev>
In-Reply-To: <359365@nixpkgs.nixlore.dev>
References: <359365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359365#issuecomment-2585573393
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > For `networking.useNetworkd`, the module did not force it to `true` because I found waagent also works well with NetworkManager, so I'd prefer to leave this option to end-user. I did a quick search and did not see any azure modules setting `systemd.network.enable = true;` by default, but please let me know if I've missed anything.
> 
> It is enabled by cloud-init module:
> 
> https://github.com/NixOS/nixpkgs/blob/bffc22eb12172e6db3c5dde9e3e5628f8e3e7912/nixos/modules/services/system/cloud-init.nix#L174

Thank you @SamLukeYes, I have added `networking.useNetworkd = true;` and rebased in the latest iteration.
