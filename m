From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "xz: 5.4.6 -> 5.6.1"
Date: Sat, 30 Mar 2024 12:52:58 +0000
Message-ID: <300028.c2028044757@nixpkgs.nixlore.dev>
In-Reply-To: <300028@nixpkgs.nixlore.dev>
References: <300028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300028#issuecomment-2028044757
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> New -rapidfix branches for those who want to opt in to immediate security fixes even if they have to recompile everything

I don't think you understand the significance of rebuilding the bootstrap tools. Even with a build farm and tuned remote builders this can easily take an entire day or more which is extremely impractically for anyone to use. It arguable way easier to ditch the current staging-next branch and replace it in such situations. 

Using system.replaceRuntimeDependencies in those situations is easier. Or if you just want to replace xz in openssh, you can work with overlays and get down to probably just a few rebuilds.

> And given that the scale of the problem will only grow as Nixpkgs gets larger and mass-rebuilds take longer, it might be good to start preparing a plan now.

Reducing the size of stdenv or the reverse deps of key packages is helping that. We already did that for openssh in the past and now updates to it can go straight to master instead of staging first.

> A significantly cut-down Hydra jobset just for critical, time-sensitive changes. Test that NixOS boots, a curated selection of the most used packages (like DEs, browsers, programming language compilers etc.) build, the most important stuff run, and that's it. Not sure how hard this would be to implement in practice.

That already exists and is called nixos-unstable-small.

> An "emergency build fund" for temporarily renting build capacity in the cloud. No clue how much this would cost or who would pay for it.

That likely does not help as much as you want it to. xz is a dependency of bootstrapping things and many things in there are not as parallelized. Also adding those builders takes time and hydra is not great at greatly utilizing them and distributing builds.
