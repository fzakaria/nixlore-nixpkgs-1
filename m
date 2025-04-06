From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Sun, 06 Apr 2025 03:09:28 +0000
Message-ID: <393287.c2781194040@nixpkgs.nixlore.dev>
In-Reply-To: <393287@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#issuecomment-2781194040
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so Xen won't boot from Limine in EFI mode when using the multiboot2 protocol because Xen requires that the EFI Boot Service is still present (it hasn't been exited by the bootloader). It sets a [special tag](https://www.gnu.org/software/grub/manual/multiboot2/multiboot.html#EFI-boot-services-tag) in the multiboot2 header to request this behaviour, which GRUB has specific support for. If it sees this tag, it passes the original EFI memory map to Xen and doesn't exit the EFI Boot Service. Xen then uses the original memory map and works out a bunch of memory mapping stuff as it has more detail about how things are mapped, and then exits the EFI Boot Service itself. Limine doesn't support this behaviour, does not have support for this option tag, and exits the EFI Boot Service prior to creating a memory map to be passed to the Multiboot payload, so it won't work unless this Multiboot2 tag is supported by Limine.

I took a look at what would be needed to add support for this to Limine and it's non-trivial, especially after reading [the code in GRUB](https://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/loader/multiboot_mbi2.c#n810) which handles this behaviour (looking at the `keep_bs` variable is a good way to follow it). I'll file an issue upstream with Limine, but I'd also totally understand if this is not something the Limine developers want to support. It's a fairly big workaround created in the Multiboot2 spec for enabling Xen to get access to the memory information it needs under EFI when booted via multiboot2.

For this PR, I'm going to recommend we stick with the current EFI protocol code and I'll file that issue upstream.
