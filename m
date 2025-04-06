From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Sun, 06 Apr 2025 04:50:28 +0000
Message-ID: <393287.c2781219155@nixpkgs.nixlore.dev>
In-Reply-To: <393287@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#issuecomment-2781219155
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lzcunt @CertainLach @SigmaSquadron - I've reworked this PR slightly to cover a few topics:
 - The new multiboot fields in the Xen bootspec extension have been moved to a v2 extension (with v1 to be deprecated in the future).
 - The EFI boot builder for systemd-boot supports both v1 and v2 bootspec extensions for  backwards & forwards compatibility with generations built with earlier versions of the module to faciliate rollback etc.
 - Given multiboot2 didn't work out for Xen, this PR is using the efi protocol for Limine, and generates the files. The Limine install script has been updated to use the v2 extension so it has the details required for multiboot and EFI booting
