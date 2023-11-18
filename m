From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bcachefs: soft-deprecate 'linuxPackages_testing_bcachefs'
Date: Sat, 18 Nov 2023 08:26:27 +0000
Message-ID: <267640.c1817441616@nixpkgs.nixlore.dev>
In-Reply-To: <267640@nixpkgs.nixlore.dev>
References: <267640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267640#issuecomment-1817441616
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> they just got on the bcachefs hype train

As someone who jumped on when it was still powered by steam and coal (with nixos 21.05?) & 4 passengers.

The hard-coded reference to `linux_testing_bcachefs` has always been a pain point for me trying to use newer kernels, I have a permanent mkForce to allow me to run my own version, keeping it around might be *more* of an issue over the next 6 months, especially since the current kernel is only a month old already out of date being a non-lts kernel.

I would prefer completely removing the linux_testing_bcachefs reference ASAP, I highly doubt anyone is *using it externally*, it's only for `filesystems/bcachefs.nix`, I wouldn't even consider this a breaking change since it's not an external API, it's a hacky internal implementation detail.

My only issue is that plenty of Linux kernels prior to 6.7 actually support bcachefs, I would rather the assertion check the kernel config, or be removed to avoid breaking setups that should work. (like my current stable/testing [hybrid jank](https://github.com/YellowOnion/nixos-config/blob/master/purple.nix#L14-L31))

Because it's bcachefs and experimental, IDAF if it breaks things or even being back ported to 23.11 at a later date, as long as the a fix is easy, (like privoding the solution in the error), and I wouldn't know how to turn off an assertion like that, if I kept using kents master on v6.6.

I think @Mic92 's idea of merging after fork makes the most sense with the time window.

Also has anyone seen or heard from @davidak in a while? maybe it's time to remove from maintainers.
