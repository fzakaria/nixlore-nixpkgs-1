From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.kernels.linux_5_10
Date: Wed, 07 May 2025 04:27:51 +0000
Message-ID: <403985.c2857001339@nixpkgs.nixlore.dev>
In-Reply-To: <403985@nixpkgs.nixlore.dev>
References: <403985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403985#issuecomment-2857001339
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is... interesting...?

I don't see the relation between the error message, the commits you pointed at for the kernel, nor the commit you pointed at in pahole either.

I tried reproducing it on a beefy machine I can access at work (not nixos), but couldn't reproduce with the .config I had at hand (enabling OF_OVERLAY and upgrading pahole manually) either, so it must be something like some limit was reached and there's a different root cause, or some other part of the toolchain is also relevant...

I'll try rebuilding through nix when I get home tonight and check why exactly this fails

FWIW, OF_OVERLAY is probably useless for x86_64 builds, but aarch64 folks probably require it (at least those that use overlays), so if 5.10/aarch64 is somewhat supported we probably want to check a bit further; if x86 is all we care about I think it's fine to just disable it.
Either way I agree it's better than no build if people still use such an old kernel. Well, in the grand scheme of things getting such people to upgrade is probably even better, but that's not my choice :grin:
