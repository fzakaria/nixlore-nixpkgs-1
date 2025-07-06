From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: Make all OVMF images from QEMU package available
Date: Sun, 06 Jul 2025 14:22:23 +0000
Message-ID: <421549.c3041796274@nixpkgs.nixlore.dev>
In-Reply-To: <421549@nixpkgs.nixlore.dev>
References: <421549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421549#issuecomment-3041796274
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This looks pretty good to me, and probably the better move over what my PR did.
> 
> I'm not convinced that using the pre-built binaries from qemu with unclear provenance over the source-built ones from nixpkgs is a good idea.

I share a similar concern about QEMU's decision to distribute the blobs and let the maintainers [update them as needed](https://gitlab.com/qemu-project/qemu/-/commits/master/pc-bios?ref_type=heads), but I want to make sure there's no misunderstanding among both the current and future reviewers of this PR: all the current VMs in production, using `virtualisation.libvirtd` uses these exact images, distributed by QEMU. The `[...].qemu.ovmf` submodule, allowed bringing in a configurable subset of images from `pkgs.OVMF`, compiling them from Debian Salsa hosted repository of edk2; but they were never used for the last 6 years, because of the aforementioned change in libvirt in 2019.

This PR does not subtly change the threat model for the current users under them.
