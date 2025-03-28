From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Fri, 28 Mar 2025 04:21:04 +0000
Message-ID: <393287.c2760141290@nixpkgs.nixlore.dev>
In-Reply-To: <393287@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#issuecomment-2760141290
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fixup commits should be squashed - `git-rebase -i HEAD~6` and then move the limine fixup commits right after the original Limine commit and mark them as fixup, do the same for the Xen fixup commit.

Not sure about Xen, but Limine commit messages should be labeled `nixos/limine:`.

UEFI should be tested. I can't do that because my configuration is incompatible with Xen (I use the old stage-1 initrd). We can likely get away with dropping the Xen EFI executable and never using it in the Limine script.

To my eyes, the multiboot2 issue in Limine looks like an unimplemented feature in Limine, I'll report that upstream. We can use multiboot1 until it's fixed.
