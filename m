From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bcachefs: soft-deprecate 'linuxPackages_testing_bcachefs'
Date: Sat, 18 Nov 2023 12:09:48 +0000
Message-ID: <267640.c1817491591@nixpkgs.nixlore.dev>
In-Reply-To: <267640@nixpkgs.nixlore.dev>
References: <267640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267640#issuecomment-1817491591
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > they just got on the bcachefs hype train
> 
> As someone who jumped on when it was still powered by steam and coal (with nixos 21.05?) & 4 passengers.
> 
> The hard-coded reference to `linux_testing_bcachefs` has always been a pain point for me trying to use newer kernels, I have a permanent mkForce to allow me to run my own version, keeping it around might be _more_ of an issue over the next 6 months, especially since the current kernel is only a month old already out of date being a non-lts kernel.

We are not saying to keep the hard-coded reference?

> 
> I would prefer completely removing the linux_testing_bcachefs reference ASAP, I highly doubt anyone is _using it externally_, it's only for `filesystems/bcachefs.nix`, I wouldn't even consider this a breaking change since it's not an external API, it's a hacky internal implementation detail.

No, this API was observed, it's not a hacky internal implementation detail. Nixpkgs, alas, has no API stability, which often means that all API is public and should be stable.

> My only issue is that plenty of Linux kernels prior to 6.7 actually support bcachefs, I would rather the assertion check the kernel config, or be removed to avoid breaking setups that should work. (like my current stable/testing [hybrid jank](https://github.com/YellowOnion/nixos-config/blob/master/purple.nix?rgh-link-date=2023-11-18T08%3A26%3A27Z#L14-L31))

Sure.

> Because it's bcachefs and experimental, IDAF if it breaks things or even being back ported to 23.11 at a later date, as long as the a fix is easy, (like privoding the solution in the error), and I wouldn't know how to turn off an assertion like that, if I kept using kents master on v6.6.

This is not how we do things in nixpkgs, there's a high quality standard of trying very hard at not breaking everyone's setups. We write a bunch of tests for that, we test, etc. If the idea is to have an experimental bcachefs with no carefulness, let's move bcachefs out of tree, this would be more honest.

---

In the meantime, I clarify my demands (which I believe are done by @Madouura):

- let's merge this with deprecation in mind and leave people's setup on the old 6.4 and put a nasty warning "Please upgrade to 6.7-rc1 or 6.7-rcX whenever it's released (link to some tracking issue in nixpkgs)".
- Offer some migration documentation or troubleshooting documentation in the manual, given what we see again in support channels, this is necessary *out of respect*, Nixpkgs is used by a LOT of people, it's bound to create who will use bcachefs and then go into bcachefs' support channels.
- Offer tests to migrate from old kernel to new kernel to help us to pull the cord on the old kernel (optional, but this is what I would expect someone to do if they wanted to be careful about bcachefs) — this is in general very useful to prevent any surprise bcachefs change as it is an experimental filesystem.

Note that branch-off is in 2 days, if this PR doesn't go through in time, we can backport the relevant contents.
