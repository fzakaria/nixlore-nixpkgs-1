From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Wed, 14 Aug 2024 10:55:17 +0000
Message-ID: <324911.c2288442454@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2288442454
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> on my spare testing device (i7-9700K with B360M chipset, NixOS booted via EFI)

That's *exactly* my test bench too, though it also worked on my main PC.

> and everything works with the exception of the systemd unit `xendriverdomain.service` which was left there with a failed status (exited with `1`). This does not prevent me from creating and booting DomUs though.

I've gotten the exact same error, though I have no idea why. Running `xl devd` magically works, and in my testing, the systemd service never had logs to present; it only started, failed, and refused to elaborate.

> * Build another NixOS image and dump that into an LVM LV, boot it as a PVH guest with grub-pvh, and interact with it via `xl console`

Wait, GRUB PVH just works? I thought we still needed to build the appropriate image in #121514.

> Really looking forward to running this in production in the near future, though I want to apologize that I might not have enough knowledge to understand every line of the PR.

No need! Thanks for testing this as thoroughly.
