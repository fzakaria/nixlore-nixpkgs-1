From: "ozwaldorf" <ozwaldorf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: unstable fails to load luks encrypted btrfs drive
Date: Fri, 12 Apr 2024 12:40:09 +0000
Message-ID: <303246.c2051685778@nixpkgs.nixlore.dev>
In-Reply-To: <303246@nixpkgs.nixlore.dev>
References: <303246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303246#issuecomment-2051685778
X-GitHub-Login: ozwaldorf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check out my flake already linked in the issue description @betalars, the only difference from what's there is I had the btrfs root partition mounted to root instead of the current ext4 partition in [`system/hardware-configuration.nix`](https://github.com/ozwaldorf/flake/blob/main/system/hardware-configuration.nix)

I tried both /dev/by-id (nixos default) and /dev/by-label in the hardware config, for the btrfs drive, both failed to come online on unstable but would on stable. Afaik it's preferable to use by id or label to avoid any possible issues with how the kernel mounts the drives (and why nixos has it as the default in the generated hardware config)

Side note: Could this be related to stateVersion? Started with 23.11, but upgraded to 24.05? Seems weird that this would only affect btrfs and not ext4 though
