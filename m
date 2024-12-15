From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mstflint: 4.29.0-1 -> 4.30.0-1
Date: Sun, 15 Dec 2024 20:53:08 +0000
Message-ID: <354407.c2544057963@nixpkgs.nixlore.dev>
In-Reply-To: <354407@nixpkgs.nixlore.dev>
References: <354407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354407#issuecomment-2544057963
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 354407`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.mstflint_access
- linuxPackages_5_4_hardened.mstflint_access

  :x: 1 package failed to build:

- linuxPackages_lqx.mstflint_access (linuxKernel.packages.linux_lqx.mstflint_access)

  :white_check_mark: 18 packages built:

- linuxKernel.packages.linux_5_10.mstflint_access
- linuxPackages_5_10_hardened.mstflint_access (linuxKernel.packages.linux_5_10_hardened.mstflint_access)
- linuxKernel.packages.linux_5_15.mstflint_access
- linuxPackages_5_15_hardened.mstflint_access (linuxKernel.packages.linux_5_15_hardened.mstflint_access)
- linuxKernel.packages.linux_5_4.mstflint_access
- linuxKernel.packages.linux_6_1.mstflint_access
- linuxKernel.packages.linux_6_11.mstflint_access
- linuxPackages_6_11_hardened.mstflint_access (linuxKernel.packages.linux_6_11_hardened.mstflint_access)
- linuxPackages_latest.mstflint_access (linuxKernel.packages.linux_6_12.mstflint_access)
- linuxPackages_6_1_hardened.mstflint_access (linuxKernel.packages.linux_6_1_hardened.mstflint_access)
- linuxPackages.mstflint_access (linuxKernel.packages.linux_6_6.mstflint_access)
- linuxPackages_hardened.mstflint_access (linuxPackages_6_6_hardened.mstflint_access)
- linuxPackages_latest-libre.mstflint_access (linuxKernel.packages.linux_latest_libre.mstflint_access)
- linuxPackages-libre.mstflint_access (linuxKernel.packages.linux_libre.mstflint_access)
- linuxPackages_xanmod.mstflint_access (linuxKernel.packages.linux_xanmod.mstflint_access)
- linuxPackages_xanmod_latest.mstflint_access (linuxKernel.packages.linux_xanmod_latest.mstflint_access ,linuxPackages_xanmod_stable.mstflint_access)
- linuxPackages_zen.mstflint_access (linuxKernel.packages.linux_zen.mstflint_access)
- mstflint

---

the broken package is because of linux-config doing:
```
       > error: unused option: SCHED_CLASS_EXT
```
Which I have seen on a lot of other PRs, too, so unrelated.
