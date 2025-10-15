From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: Make all OVMF images from QEMU package available
Date: Wed, 15 Oct 2025 14:33:29 +0000
Message-ID: <421549.c3406768628@nixpkgs.nixlore.dev>
In-Reply-To: <421549@nixpkgs.nixlore.dev>
References: <421549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421549#issuecomment-3406768628
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DaRacci, after looking into this problem, I think automatically generating the JSON firmware descriptors for a given OVMF build is not a very viable solution. That's because the features of the firmware need to be explicit in the JSON descriptors and, although we have enough information to know if we should add "requires-smm" or "secure-boot", we do not have that information for other features such as "acpi-s3". Other distros (Debian, Arch Linux, ...) are currently updating their firmware JSONs manually.

To be honest, I think this could be solved by adding another output to the OVMF derivation, which would include the JSON firmware descriptors; however, we still need to figure out how to get the JSON descriptors. One way would be to keep them in nixpkgs and update them over time as needed, but I think a preferable way would be to use [the ones provided by Debian](https://salsa.debian.org/qemu-team/edk2/-/tree/debian/latest/debian/descriptors) and then replace the paths with nix store paths. ~~The problem with the latter approach is that the OVMF version that nixpkgs is using is a bit old and does not have those descriptors.~~ We can add those descriptors to the sparse checkout, I think.

If you require OVMF in your config, the solution I would recommend for now would be:
- find/write JSON firmware descriptors for the firmware you're building
- add them as templates to your configuration repository
- in your configuration repository, create a derivation that links all files from QEMU and adds those JSON firmware descriptors (after patching them with the OVMF path) to the `/share/qemu/firmware` folder
- set `virtualisation.qemu.package` to your newly created derivation

The firmware descriptors should be copied to the `/run/libvirt/nix-ovmf/` automatically and recognized by libvirt.
