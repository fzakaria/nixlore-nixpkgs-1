From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDenoPackage: init
Date: Mon, 14 Jul 2025 14:39:45 +0000
Message-ID: <419255.c3069860776@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255#issuecomment-3069860776
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wish I understood this sooner 😄

Yes, sorry, it’s a bit arcane :) Basically, without IFD, everything is a strictly‐separated two‐stage process: evaluation happens and produces a graph of `.drv`s, and then those are built to produce outputs. Since we use neither built‐in fetchers nor IFD in Nixpkgs, that means that nothing about the `.drv`s can depend on anything outside of Nixpkgs, and that therefore we can’t use any non‐vendored lock files. You can use the `allow-import-from-derivation` Nix setting to ensure your design works with it.

> I made this graph to convey the architecture for the fetcher I have in mind now. Does this make sense to you? Do you see any issues with it?

Some thoughts:

1. If I understand your graph right, I don’t think you can have a derivation that produces one FOD output and one non‐FOD output. So annotating the JSON would have to be a separate derivation.

2. There may be Deno packages that have no lock file checked in upstream. Ideally we convince upstreams to fix this, but sometimes they’re unwilling. We would still like to be able to package these in Nixpkgs. Usually, what we do there is accept generating and vendoring a lock file in Nixpkgs for that case and do `importCargoLock` or equivalent. I think that your current design would not permit this, because the conversion derivation in the middle would be IFD.

3. We probably don’t want the cache conversion to be a separate derivation from the actual build of the package, because it will bloat cache.nixos.org. The transitive closure of everything always gets pushed out to the cache, so in general a split of “FOD that analyses the lock file, does all the fetching, and processes as little as possible” + “language‐specific builder that consumes the FOD output, converts it as appropriate, and does the build” wastes the minimum amount of duplicated space. IIRC with Rust we have another derivation in the middle that may not be ideal in terms of cache usage, I forget whether @TomaSajt regrets this or not :)

I would personally suggest just trying to handle the Deno case for now. Changing the architecture of all fetchers is a really big task and sadly the architectures of various package managers are not as uniform as we might like, so we often need per‐package‐manager logic. More uniformity in this regard would be a good thing, but I worry that trying to tackle it would bog down the process here due to the need to get many ecosystems on board; I already regret that we had to revert the first time around here and think it would be good to be able to ship the results of your work as soon as we can. Keeping the design specific will make it much easier to get merged into Nixpkgs and common elements with other fetchers can be teased out later.
