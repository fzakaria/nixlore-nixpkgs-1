From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lkrg: 0.9.5 -> 0.9.7, switch to finalAttrs
Date: Mon, 06 Nov 2023 01:45:13 +0000
Message-ID: <263950.r1714148745@nixpkgs.nixlore.dev>
In-Reply-To: <263950@nixpkgs.nixlore.dev>
References: <263950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263950#pullrequestreview-1714148745
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Result of `nixpkgs-review pr 263950` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- linuxKernel.packages.linux_4_19.lkrg
- linuxKernel.packages.linux_4_19_hardened.lkrg
- linuxKernel.packages.linux_5_4.lkrg
- linuxKernel.packages.linux_5_4_hardened.lkrg
- linuxKernel.packages.linux_latest_libre.lkrg
- linuxKernel.packages.linux_zen.lkrg
- linuxPackages_4_19_hardened.lkrg
- linuxPackages_5_4_hardened.lkrg
- linuxPackages_latest-libre.lkrg
- linuxPackages_latest.lkrg
- linuxPackages_zen.lkrg

  13 packages built:

- linuxKernel.packages.linux_5_10.lkrg
- linuxPackages_5_10_hardened.lkrg (linuxKernel.packages.linux_5_10_hardened.lkrg)
- linuxKernel.packages.linux_5_15.lkrg
- linuxPackages_5_15_hardened.lkrg (linuxKernel.packages.linux_5_15_hardened.lkrg)
- linuxPackages.lkrg (linuxKernel.packages.linux_6_1.lkrg)
- linuxPackages_hardened.lkrg (linuxPackages_6_1_hardened.lkrg)
- linuxKernel.packages.linux_6_5.lkrg
- linuxPackages_6_5_hardened.lkrg (linuxKernel.packages.linux_6_5_hardened.lkrg)
- linuxPackages-libre.lkrg (linuxKernel.packages.linux_libre.lkrg)
- linuxPackages_lqx.lkrg (linuxKernel.packages.linux_lqx.lkrg)
- linuxPackages_testing_bcachefs.lkrg (linuxKernel.packages.linux_testing_bcachefs.lkrg)
- linuxPackages_xanmod.lkrg (linuxKernel.packages.linux_xanmod.lkrg)
- linuxPackages_xanmod_latest.lkrg (linuxKernel.packages.linux_xanmod_latest.lkrg ,linuxPackages_xanmod_stable.lkrg)

All builds pass and changes look okay, but I'm not a user of this kmod so can't comment on the module working correctly, nor do I know how to test it.

I think commit titles should use `linuxPackages.lkrg` though. A top-level `lkrg` attribute doesn't exist, so OfBorg doesn't test this. `linuxPackages.lkrg` should hopefully make it try to build it for the default kernel version.
