From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.packages.linux_6_10.nvidia_x11_legacy390: compatible with kernel <= 6.10
Date: Sun, 25 Aug 2024 12:22:55 +0000
Message-ID: <337062.c2308810791@nixpkgs.nixlore.dev>
In-Reply-To: <337062@nixpkgs.nixlore.dev>
References: <337062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337062#issuecomment-2308810791
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Kiskae Do you have a clue on how to fix this?

If you look in that repository you need to apply the patches in order. You only applied the patch for linux 6.10, so all the breakages between 6.1 and 6.10 are still broken.

Looking at `PKGBUILD` this is the order:

>     # Restore phys_to_dma support (still needed for 390.138)
>     # From loqs via https://bugs.archlinux.org/task/58074
>     patch -Np1 -i ../kernel-4.16+-memory-encryption.patch
> 
>     # From Joan Bruguera via Ike Devolder
>     patch -Np1 -i ../kernel-6.2.patch
> 
>     # From Ike Devolder
>     patch -Np1 -i ../kernel-6.3.patch
> 
>     # From Joan Bruguera via duht
>     patch -Np1 -i ../kernel-6.4.patch
> 
>     # From Joan Bruguera via Witscher
>     patch -Np1 -i ../kernel-6.5.patch
> 
>     # From canolucas
>     patch -Np1 -i ../kernel-6.6.patch
> 
>     # From Joan Bruguera
>     patch -Np1 -i ../kernel-6.8.patch
> 
>     # From loqs
>     patch -Np1 -i ../gcc-14.patch
> 
>     # From Ike Devolder, edited by drankinatty
>     patch -Np1 -i ../kernel-6.10.patch
