From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Sun, 06 Apr 2025 07:06:52 +0000
Message-ID: <393287.c2781276433@nixpkgs.nixlore.dev>
In-Reply-To: <393287@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#issuecomment-2781276433
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd introduced a few bugs when adapting the systemd-boot builder for Xen to handle the v1 & v2 bootspec detection so that newer and older generations could be rebuild using  the script. I've fixed those up through a few iterations and those are all fixed now.

I've also done further testing on the current version of this PR, on real hardware, and the following works:
 - EFI via systemd-boot using the generated UKI, booted and tested on my UEFI test machine
 - EFI via Limine using the Xen EFI binary + the generated Xen efi configuration in the Limine install script, booted and tested on my UEFI test machine
 - BIOS via Limine using the Xen multiboot binary with the multiboot1 protocol (until Limine 9.2.2 is available), booted and tested on the CSM implementation on my UEFI test machine

So in summary, all the modes which this PR aims to support, are all booting successfully, and all new functionality has been moved to the `v2` bootspec extension.

Systems with `v1` bootspec extensions in the bootspec (boot.json file) for a given previous generation will still be able to use this code to move back & forth between newer and older versions of the module when using systemd-boot to load Xen.

Only system generations with a `v2` bootspec extension (and the new schema) will be able to use Limine to boot Xen via BIOS or EFI.

With this, I think all feedback & possible use cases for this PR are covered. Let me know if any questions or further feedback. I think it would make sense to wait for 9.2.2 of Limine is merged before merging this, as it'd be best to switch the `mulitboot` entry for Limine BIOS boot to `multiboot2` for future-proofing, but it's not a blocker - both will work on Limine 9.2.2 when it's merged. It would be super easy to switch to multiboot2 later as well, it'd be a single-line diff.
