From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/azure: move image-specific configs from azure-common to azure-image, fix console output
Date: Sun, 01 Dec 2024 02:47:11 +0000
Message-ID: <359365.c2509537411@nixpkgs.nixlore.dev>
In-Reply-To: <359365@nixpkgs.nixlore.dev>
References: <359365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359365#issuecomment-2509537411
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Added `fileSystems.<name>.label` in the latest iteration.
>
>
>
> @codgician I cannot see that in your latest push yet, it still shows `device = "/dev/disk/by-label/...` for me in multiple places.

The device definition has to be preserved because it is directly referenced if `boot.growPartition` is enabled: https://github.com/NixOS/nixpkgs/blob/ac35b104800bff9028425fec3b6e8a41de2bbfff/nixos/modules/system/boot/grow-partition.nix#L40. If removed it leads to build failure.

A line of `inherit (cfg) label;` is added beneath for users needing to access the label.
