From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Tue, 30 Jul 2024 11:59:23 +0000
Message-ID: <330917.r2207460947@nixpkgs.nixlore.dev>
In-Reply-To: <330917@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#pullrequestreview-2207460947
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The biggest reason I didn't upstream this kernel to Nixpkgs is that CachyOS' staff doesn't like debugging kernels which the config (`/proc/config.gz`) does not match 100% the one he wrote. With what this PR has now, all the configs from `CachyOS/linux-cachyos` is being discarded, instead you'll have the `configfile` from the generic Nixpkgs' kernel with what you added to `structuredExtraConfig`.

And if you try to add the right `configfile`, you'll have to solve two problems with Nixpkgs: (1) it's currently impossible to merge `configfile` with `structuredExtraConfig`; (2) it's impossible to generate `passthru.config` from a `configfile` without IFD.

My second reason is that this might be too much for a Nix store cache without GC, as the one Nixpkgs is linked to. Remember that all the kernel modules derivations are rebuilt for every kernel in Nixpkgs.

---

EDIT: The solution I put in my flake for the two mentioned problems:
- For (1) I re-create the `configfile` with the extra config in a derivation using `kconfig`: https://github.com/chaotic-cx/nyx/blob/main/pkgs/linux-cachyos/prepare.nix
- For (2), when bumping the kernels, I convert it to a .nix and store it in the repo itself: https://github.com/chaotic-cx/nyx/blob/main/pkgs/linux-cachyos/lib/kconfig-to-nix.nix
