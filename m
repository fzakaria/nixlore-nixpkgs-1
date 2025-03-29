From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Sat, 29 Mar 2025 06:34:57 +0000
Message-ID: <393287.c2763190315@nixpkgs.nixlore.dev>
In-Reply-To: <393287@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#issuecomment-2763190315
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;DR - I got Xen EFI booting, it currently requires the EFI protocol and the EFI binary for reasons I elaborate on below. Both BIOS and UEFI booting works with this PR, and I've tested it on physical hardware which supports both BIOS (via CSM) and UEFI booting, using Limine as the bootloader, and both produce a working Xen hypervisor with a NixOS dom0. I've also cleaned up the commits and split them into `nixos/xen:`, `nixos/limine:` and `xen:` commits encapsulating the relevant NixOS module changes being made, and the Xen package changes being made, into their respective commits.

In detail:

I managed to find an AMD system in my workshop with a stock UEFI implementation, so spent most of the day working out and testing how to get Xen EFI booting with Limine, and making changes to the install script to do this in the cleanest way that worked. So, I've pushed some changes to the script to be able to build per-generation directories for Xen, with the required files and configuration files for EFI-booting, and added cleanup of this directory on each run of the script as well. I've simplified the config entry code a little, and also added a helper funcition for dealing with the complexities of Xen EFI, which is only called when there is a Xen bootspec extension present for a system generation, and if `efiSupport` is enabled. I have tested this code and have been able to boot Xen with a NixOS dom0 under a standard UEFI firmware via Limine using this PR. There didn't seem to be any issues with the resulting system or Xen functionality, either.

I also found a bug related to multi-generations and generated Limine configurations for Xen. As the files were being produced in `/boot/limine/xen` for all generations, if the Xen artifacts changed without the filenames changing, the generated hashes in the Limine configuration file would match in some generations, but not in others. Typically, the newer generations would not match, based on generation build order. As part of enabling EFI booting (which needs the files and config file in the same directly) I moved to using a per-generation directory for Xen related artifacts, to prevent this collision and allow EFI booting without needing to produce a UKI for Xen.

Ideally, we would just use `multiboot2` for both EFI and BIOS booting, which would further simplify the menu generation, and remove the need for the EFI artifacts and EFI configuration files for Xen to enable EFI booting. Per Xen documentation this should work for both BIOS and UEFI. I believe this is currently possible with GRUB2, also.

On systems with both `biosSupport` and `efiSupport`, both entries will be generated. If the system supports both UEFI and BIOS via CSM or similar like my test system does, I have tested booting both the BIOS (CSM) Limine install in the MBR, and Xen via the generated BIOS entries, and also tested the UEFI Limine install, and booting the EFI Xen entries generated, and both work without any issues. Either `efiSupport` or `biosSupport` can be disabled to disable either generation of the Xen EFI and general Xen multiboot menu entries respectively. The only issue with both enabled is that Limine doesn't hide EFI entries on BIOS-booted Limine, so those entries will show up but won't boot. If they are the default (first) entry, that would mean the next entry would need to be selected. I've opened an upstream issue for this.

Relevant Xen docs:
 - https://xenbits.xen.org/docs/unstable/hypervisor-guide/x86/how-xen-boots.html
 - https://wiki.xenproject.org/wiki/Xen_EFI
 - https://xenbits.xen.org/docs/unstable/misc/efi.html

Relevant upstream issues:
 - https://github.com/limine-bootloader/limine/issues/482
 - https://github.com/limine-bootloader/limine/issues/483
 - https://github.com/limine-bootloader/limine/issues/484
