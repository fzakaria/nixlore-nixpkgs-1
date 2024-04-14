From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux kernel: prefer zstd where possible
Date: Sun, 14 Apr 2024 09:54:01 +0000
Message-ID: <302300.c2053989580@nixpkgs.nixlore.dev>
In-Reply-To: <302300@nixpkgs.nixlore.dev>
References: <302300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302300#issuecomment-2053989580
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I need a bit of feedback on how to resume here:

##### zram/zswap

ZRAM_MULTI_COMP was enabled in https://github.com/NixOS/nixpkgs/pull/303821#event-12457866752, so we need Z3FOLD here and are done with it.

##### firmware

I think we're good with 4.4% increase. If nobody disagrees, I think this can go to master (along woth the zram/zswap stuff).

##### kernel modules

I think we all agree that the state I have pushed here isn't really acceptable (almost 30% increase of `linuxKernel.kernels.linux_6_1`). There are three options forward:

* Accept 11% increase we get by patching in `-19 --long` (as we do it for firmware blobs) via
  ```
          substituteInPlace scripts/Makefile.modinst \
          --replace-fail '$(ZSTD) -T0' '$(ZSTD) -T0 -19 --long'
  ```
  That'd be the by far quickest solution, but also the dirtiest.
* Let zstd train a dictionary on build that's used to decompress kernel modules. I'm not sure if there's a reasonable way for third-party modules to benefit from that though. However, the zstd implementation of the Linux kernel appears to support dictionaries, it's not used for the module loader however. If we consider this a viable way forward I'd probably try to write a kernel patch for that.
* (Caution: I talk about zstd not in the context of `.ko` files, but in the context of NARs): zstd provides seekable frames (i.e. the ability to decompress portions of a file without decompressing all of it). That could be used under the assumption that between most kernel releases a lot of bytes inside the packages don't change and as a result, Nix could be patched to only fetch ranges of a zstd-compressed NAR that have changed (e.g. by exchanging the hashes of ranges and determining what needs to be re-fetched). That would address the concerns about amount of stuff to download, storage of a binary cache, however it won't account for the disk space of a system.
  (credits to @RaitoBezarius how pointed me towards this idea)

I need a few more opinions from other people because I'm not sure what's the best option to proceed.

Opinions?
cc @lheckemann @k900 @alyssais @RaitoBezarius @fpletz @aviallon @alois31
