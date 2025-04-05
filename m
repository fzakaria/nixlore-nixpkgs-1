From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plymouth: plymouth-switch-root-initramfs run on stage2 systemd
Date: Sat, 05 Apr 2025 14:33:37 +0000
Message-ID: <395008.c2780760966@nixpkgs.nixlore.dev>
In-Reply-To: <395008@nixpkgs.nixlore.dev>
References: <395008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395008#issuecomment-2780760966
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 In general I am also not very confident about this module, I have no experience with plymouth just mainly looked into what Arch is doing. That said I think that the change of `systemd.services.plymouth-switch-root-initramfs` to stage 2 systemd is correct. That service is in charge of making plymouth switch back into initramfs mode which must be done when shutting down, if you think about it this only makes sense to be done in stage 2 systemd, since the point is to go back to stage 1. And for me that fixed the errors with being unable to unmount the root partition.
