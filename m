From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages_latest.prl-tools: 19.4.1-54985 -> 20.0.0-55653
Date: Thu, 12 Sep 2024 16:49:03 +0000
Message-ID: <341283.c2346788608@nixpkgs.nixlore.dev>
In-Reply-To: <341283@nixpkgs.nixlore.dev>
References: <341283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341283#issuecomment-2346788608
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! I've tested on my machine, and it seems like the following items in `nixos/modules/virtualisation/parallels-guest.nix` become unneeded after migrating to FUSE. Would you please drop them in the same PR?
> 
> * The option `hardware.parallels.autoMountShares` (which is now always true)
> * The service `systemd.services.prlfsmountd` (`prlfsmountd` no longer stays in the background, and the service fails anyway, according to `systemctl status prlfsmountd.service`)

Thanks. I have made the following updates to `parallels-guest`:

- Removed option `autoMountShares` and service definition of `prlfsmountd`.
- Added backward compatibility for removed options.
