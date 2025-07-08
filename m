From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: Make all OVMF images from QEMU package available
Date: Tue, 08 Jul 2025 16:40:47 +0000
Message-ID: <421549.c3049620940@nixpkgs.nixlore.dev>
In-Reply-To: <421549@nixpkgs.nixlore.dev>
References: <421549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421549#issuecomment-3049620940
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if I'm misunderstanding your point, but it reads like you are stating UEFI image issues due to changing nix store paths weren't a problem because we weren't able to get libvirt create UEFI backed VMs (for x86_64, aarch64, riscv, ...) in the first place. If that's the point you are intending to make, certainly that's the case. If you are stating, creation of UEFI backed VMs before #365435 was possible and did not suffer from post configuration switch path invalidation issues, then I'd love to stand corrected, if you can point me towards a working old setup; I can try to replicate a few things from the past to make this PR possibly simpler.

According to the linked PR it was not possible to create UEFI VMs *using GNOME Boxes*. Other tools were possibly unaffected, I know for sure that virt-manager was create UEFI VMs that worked fine (although the firmware wasn't indicated as UEFI in the generated XML, it was shown as such in the UI and the VMs boot properly).

To be clear, I'm not saying your PR makes the current situation any worse (in fact if the description is accurate, which I have not verified but have no reason to doubt, it does fix the vanishing store path issue). It's just that I personally like the approach of https://github.com/NixOS/nixpkgs/pull/387785 more due to the provenance of the firmware images.
