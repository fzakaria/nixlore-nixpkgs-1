From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Sat, 05 Apr 2025 21:19:32 +0000
Message-ID: <393287.c2781097861@nixpkgs.nixlore.dev>
In-Reply-To: <393287@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#issuecomment-2781097861
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CertainLach - thanks so much for testing that out! And yeah I agree with @SigmaSquadron's suggestion. I think there's a few options but retaining the existing `xen` option won't break anything and is pretty easy. Other options I can think of would be:

 - Updating everything that uses `xen` as a fallback if `xenEfi` doesn't exist (to address the issue mentioned about old generations), so both versions of the bootspec could be supported (very compatible, but not very clear behaviour)
 - Bumping the xen bootspec extension version and publishing two extensions with different schemas, then deprecating the old one (other than being a bit more clear, I don't think this has much benefit over just adding the `xen` field in a recursive set and setting it based on `xenEfi`) 

On the multiboot2+efi testing front, I've tried a bunch of things on this board I have with EFI, and I've actually realised for some reason on this machine with 9.2.2 I can't boot anything (even a straight Linux kernel + initramfs) when booting via EFI, so I'll mess around some more. At least, it doesn't seem Xen specific and I can stop comparing multiboot2 header definitions between Xen, Grub and Limine for now 😂
