From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Sat, 30 Aug 2025 06:44:33 +0000
Message-ID: <393287.rc2311818494@nixpkgs.nixlore.dev>
In-Reply-To: <393287.rc2303147333@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev> <393287.rc2303147333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#discussion_r2311818494
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py

Whilst I was developing the fix I've mentioned in a more recent comment, I looked into see if I could extend the existing Limine tests in some way which would be useful to test the parsing when Xen was enabled, and wanted to share a summary to clarify some assumptions/statements made in this thread.

- There are tests which test that Limine can be enabled in various configurations (EFI, with specializations, BIOS, etc) and that the resulting machine boots in a VM. So that's good.
- The existing tests are just validating that a machine configuration with Limine enabled in various configurations is able to boot: So in order to test this in a useful way from a Limine perspective, we would need to enable nested virtualization in the test VM in a way which satisfied Xen's hardware requirements, which as @SigmaSquadron has highlighted, is a larger engineering effort. This would enable us to test that enabling Xen and using Limine produced a bootable machine, but cannot be accomplished currently with the Limine tests alone currently.
- The current tests are testing a single generation and validating it would produce a bootable system. This would in general be useful if we could make this work for Xen, but it would not have caught the bug I found, as it was related to a single machine moving between different configurations (Xen enabled, Xen disabled). None of the current tests validate reverting configuration, so even with Xen support, bootloader testing in general could be improved to test booting, disabling or switching bootloaders, and then attempting another boot. I'm not sure at this point if the testing framework would need to be extended to cover this kind of test case, via manual manipulation of the VM state.
