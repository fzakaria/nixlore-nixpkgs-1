From: "nakato" <nakato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rkbin: Update license to unfreeRedistributableFirmware
Date: Wed, 07 Aug 2024 22:44:04 +0000
Message-ID: <332871.c2274472776@nixpkgs.nixlore.dev>
In-Reply-To: <332871@nixpkgs.nixlore.dev>
References: <332871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332871#issuecomment-2274472776
X-GitHub-Login: nakato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > There are also have some uses of rkbin via _unfreeRedistributableFirmware_ currently.
> > https://github.com/NixOS/nixpkgs/blob/fedebce6732443f184a39a9536588feb46978206/pkgs/misc/uboot/default.nix#L280-L291
> 
> This basically means "download `rkbin` only for building `ubootNanoPCT4`. In layman terms, there is no redistribution of any binaries from the `rkbin` repository. But, when talking about the `rkbin` _package_ itself, that **will get redistributed**, which needs to have the correct license.

The blob for the targeted hardware gets embedded into the resulting u-boot binary, so that is redistribution.


> Also, a bit weird but this doesn't build on my aarch64 host:
> 
> ```
> $ nix build github:nixos/nixpkgs/fedebce6732443f184a39a9536588feb46978206#ubootNanoPCT4
>        error: Package ‘arm-trusted-firmware-rk3399-2.10.0’ in /nix/store/sdxiik8s09k2h7dlnzaf8v7d2xzfzqab-source/pkgs/misc/arm-trusted-firmware/default.nix:82 has an unfree license (‘bsd3 unfreeRedistributable’), refusing to evaluate.
> ```
> 
> Does the same command build anything for you?

No, it would fail too, as that is caused by arm-trusted-firmware-rk3399 being marked *unfreeRedistributabe*.

Following why that happened it comes down to the hdcp binary in ATF.  The stance comes down to binaries in a MIT licensed repository are not covered by MIT.  If that is the case then it should not be marked *unfreeRedistributabe* but as *unfree* as it has no license.  However, I'm guessing it is marked as redistributable because of intent.
