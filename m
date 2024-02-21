From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: CONFIG_NET_SCH_FQ_CODEL=y
Date: Wed, 21 Feb 2024 20:35:23 +0000
Message-ID: <290483.c1957864631@nixpkgs.nixlore.dev>
In-Reply-To: <290483@nixpkgs.nixlore.dev>
References: <290483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290483#issuecomment-1957864631
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What does it save in practice? How big is the fq_codel ko module? And isn't this micro-optimization in the context of NixOS targets?
> 
> It's possible that NixOS could be booting from spinning-metal hard drives, as the `boot.initrd.availableKernelModules` documentation in `all-hardware.nix` makes clear:
> 
> https://github.com/NixOS/nixpkgs/blob/7394735942afb1f0f826ac9aa29f419339c85b22/nixos/modules/profiles/all-hardware.nix#L12
> 
> On such a system, fq_codel ko module could be located far away and take many milliseconds to seek and read. If we know that this module is virtually certain to be loaded on every boot, it makes sense to load it into the kernel image.

Could you set up a QEMU test with HDD (with precise values for emulating HDD, e.g. slow seek times, 7200RPM thingies) before this PR / after this PR?
