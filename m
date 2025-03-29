From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Sat, 29 Mar 2025 01:02:02 +0000
Message-ID: <393287.c2762957403@nixpkgs.nixlore.dev>
In-Reply-To: <393287@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#issuecomment-2762957403
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fixup commits should be squashed - `git-rebase -i HEAD~6` and then move the limine fixup commits right after the original Limine commit and mark them as fixup, do the same for the Xen fixup commit.
> 
> Not sure about Xen, but Limine commit messages should be labeled `nixos/limine:`.
> 
> UEFI should be tested. I can't do that because my configuration is incompatible with Xen (I use the old stage-1 initrd). We can likely get away with dropping the Xen EFI executable and never using it in the Limine script.
> 
> To my eyes, the multiboot2 issue in Limine looks like an unimplemented feature in Limine, I'll report that upstream. We can use multiboot1 until it's fixed.

Would the preference be to have the following?
 - The Limine install script changes in a single commit, with `nixos/limine:` as the commit prefix
 - The Xen module & build support changes in a single commit, with `nixos/xen:` as the commit prefix
 
 I originally had this as two PRs, one for the Xen + BootSpec changes and the other for the Limine changes to avoid this kind of thing, but if there's an established preference for how to handle it, I'm happy to re-order and squash the commits into whichever configuration is typical?
