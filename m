From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OVMF.fd: Hardcoded directory on virt-manager (can break if profile don't referrence ovmf in the configuration after nix-collect-garbage)
Date: Fri, 14 Feb 2025 18:03:43 +0000
Message-ID: <378894.c2659959249@nixpkgs.nixlore.dev>
In-Reply-To: <378894@nixpkgs.nixlore.dev>
References: <378894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378894#issuecomment-2659959249
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, this is not an OVMF bug. The files are contained in the QEMU package and picked up by the libvirt module: https://github.com/NixOS/nixpkgs/blob/795a271ba11f5a7875e314d2d197a7bd361e695f/nixos/modules/virtualisation/libvirtd.nix#L565

This approach has mutliple issues:
* There are hardcoded paths to the store libvirt will put into configuration files (see above).
* The `virtualisation.libvirtd.qemu.ovmf` options are not respected.
* The firmware binaries shipped by QEMU duplicate functionality of the OVMF package and are not built from source.

Instead JSON files should be synthesized by the libvirt module. If the blobs in the QEMU package are not used/useful, they could probably be deleted too.
