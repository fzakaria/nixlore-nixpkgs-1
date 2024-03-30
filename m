From: "physics-enthusiast" <physics-enthusiast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "xz: 5.4.6 -> 5.6.1"
Date: Sat, 30 Mar 2024 08:17:26 +0000
Message-ID: <300028.c2027966719@nixpkgs.nixlore.dev>
In-Reply-To: <300028@nixpkgs.nixlore.dev>
References: <300028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300028#issuecomment-2027966719
X-GitHub-Login: physics-enthusiast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nothing prevents you from following `staging-next` for example, if you want to rebuild stuff yourselves.
> 
> As for mechanisms that avoid rebuilds, there is NixOS option `system.replaceRuntimeDependencies`. I believe it's not commonly used by people; I'd say it's a bit cumbersome. With critical vulnerabilities you can sometimes find people posting snippets how they use it for that particular case.

Those may be decent measures for someone who regularly checks on their Nix/NixOS installation (manually picking `staging-next` commits that build for them and/or adding each vuln to `system.replaceRuntimeDependencies`) but I don't think that's necessarily a fair expectation to impose on regular users who just want to not have remote holes in their system. While keeping up with cybersecurity news could be said to be an important part of ensuring a system is secure, IMHO it's not a good look for us either (in the currently-hypothetical but arguably-inevitable future where one of these hits us directly) to continue to serve a known malicious package to unsuspecting updaters (who may have just run `nix flake update` and `nixos-rebuild` without paying attention) for [ten days](https://discourse.nixos.org/t/cve-2024-3094-malicious-code-in-xz-5-6-0-and-5-6-1-tarballs/42405/4) while `staging-next` gets pushed to `master` and then to `nixos-unstable`. And given that the scale of the problem will only grow as Nixpkgs gets larger and mass-rebuilds take longer, it might be good to start preparing a plan now.

Just throwing ideas out there, but possible compromises could include:

- New `-rapidfix` branches for those who want to opt in to immediate security fixes even if they have to recompile everything, but don't want to play commit roulette with `staging-next` (whose explicit purpose is to work through major breaking changes). It would basically be a middle ground between the `nixos-` branches and `staging-next` where the aforementioned patches would be merged as soon as they evaluate properly but mundane breaking changes and refactors will not.
- A significantly cut-down Hydra jobset just for critical, time-sensitive changes. Test that NixOS boots, a curated selection of the most used packages (like DEs, browsers, programming language compilers etc.) build, the most important stuff run, and that's it. Not sure how hard this would be to implement in practice.
- An "emergency build fund" for temporarily renting build capacity in the cloud. No clue how much this would cost or who would pay for it.
