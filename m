From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OVMF.fd: Hardcoded directory on virt-manager (can break if profile don't referrence ovmf in the configuration after nix-collect-garbage)
Date: Fri, 28 Mar 2025 20:04:02 +0000
Message-ID: <378894.c2762337207@nixpkgs.nixlore.dev>
In-Reply-To: <378894@nixpkgs.nixlore.dev>
References: <378894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378894#issuecomment-2762337207
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same problem, it appears `libvirtd` takes the paths of the firmware from the `json` files and then hardcodes these in the VM definition. So you'd need to "refresh" the VM xml after each garbage-collect.

If we would agree that we only need one active `qemu` package instance on a given NixOS system, we should probably write `/run/qemu/...` or `/run/libvirtd/...` paths instead of store paths to the `json` files?

BUT: since here we rely on `systemd.tmpfiles.rules` for both the `/var` and `/run` links, we can only activate this in a NixOS module (service), not in a package. Not sure if there are use cases where a package (standalone `qemu` maybe?) would access the `json` in `/var/lib/` and be pointed to a non-existent `/run` path then? If this is not the case we could have the `libvirtd` module consistently take care of this like in @mjm proposal?

EDIT: I just tried the PR, actually I mistook it for a fix also related to the EFI firmware, which was my main problem, but this seems to be notably missing?
