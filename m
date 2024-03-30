From: "physics-enthusiast" <physics-enthusiast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "xz: 5.4.6 -> 5.6.1"
Date: Sat, 30 Mar 2024 13:52:07 +0000
Message-ID: <300028.c2028076938@nixpkgs.nixlore.dev>
In-Reply-To: <300028@nixpkgs.nixlore.dev>
References: <300028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300028#issuecomment-2028076938
X-GitHub-Login: physics-enthusiast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think you understand the significance of rebuilding the bootstrap tools. Even with a build farm and tuned remote builders this can easily take an entire day or more which is extremely impractically for anyone to use. It arguable way easier to ditch the current staging-next branch and replace it in such situations.

I've had Actions Runners time out after only making it to `bootstrap-stage2-stdenv-linux` when attempting emulated "cross"-compilation, so I'm very much aware. But surely bootstrap-tools + only the packages you need > bootstrap-tools + all 200k dependents. A day is still better than 10, especially since I'm not suggesting we force everyone onto this branch, just that it be an option. If this happens regularly it would indeed be impractical, but (for example) RCE in a package fundamental enough to cause such a rebuild would justify it, no? When there is no ongoing crisis `nixos-unstable-quickfix` would mirror `nixos-unstable`, so suddenly having long build times could actually double as an indicator that something is wrong.

> Using system.replaceRuntimeDependencies in those situations is easier. Or if you just want to replace xz in openssh, you can work with overlays and get down to probably just a few rebuilds.

Again, that is a fine solution for those of us who are already here. Having `nix flake update` give an infected package to anyone not paying attention for 10 days after we find out is *still a bad look*.

> Reducing the size of stdenv or the reverse deps of key packages is helping that. We already did that for openssh in the past and now updates to it can go straight to master instead of staging first.

That helps with the build times, but the fundamental problem remains that we are delaying *vital security updates* by rebuilding the universe for the sake of a *convenience feature*, and that universe is only going to get bigger.

> That already exists and is called nixos-unstable-small.

Aren't merges to that branch also blocked by `staging-next`? Not a rhetorical question, I haven't looked too closely at the `-small` channels yet.

> That likely does not help as much as you want it to. xz is a dependency of bootstrapping things and many things in there are not as parallelized. Also adding those builders takes time and hydra is not great at greatly utilizing them and distributing builds.

Fair enough.

Apologies if I'm coming off as a bit too harsh, just legitimately perplexed that there is no fast-ring with *just* the critical fixes. It seems to me (and I could be wrong) that as of now the only options are a) get patches for exploitable code more than a week late, or b) regression beta-tester.
