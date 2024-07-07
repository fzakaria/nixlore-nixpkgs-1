From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Sun, 07 Jul 2024 14:39:30 +0000
Message-ID: <324911.c2212472602@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2212472602
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid not. xen.efi boots the kernel cmdline added to xen.cfg, and the NixOS activation needs the init=$toplevel/init argument, which is only available in the script builder through Bootspec.

I've discussed this extensively with K900, as well as with the Bootspec maintainers to see if there was a better way to get it, but Xen is an edge case that tries to be its own bootloader while also being booted from another bootloader. This is pretty much the only solution that doesn't require building an entirely new bootloader specification for Xen (though that should come later with Lanzaboote).

It is impossible to produce the $toplevel path during evaluation, as it'd lead to an infinite recursion. The solution is to patch the individual bootloader build scripts (GRUB already does this for legacy boot). Regarding maintenance, I'd be happy to maintain this simple if conditional and generation regex in the long term; most of the code I've added is reused from the generation cleanup function anyway.
