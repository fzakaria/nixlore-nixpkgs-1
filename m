From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Partially revert "treewide: remove usage of deprecated apple_sdk framework stubs"
Date: Mon, 21 Apr 2025 19:59:35 +0000
Message-ID: <400565.c2819383013@nixpkgs.nixlore.dev>
In-Reply-To: <400565@nixpkgs.nixlore.dev>
References: <400565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400565#issuecomment-2819383013
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I understand that, but I think the question is whose problem that is.

I'm not saying this is your problem to fix, far from it - that's why I immediately put up a PR for cabal2nix as well. For me, the best solution would be that all nixpkgs-specific things are maintained in the nixpkgs repo and not in the cabal2nix repo. In that case, the current situation would have not come up at all. But the way there is not easy.

> If we’re talking about the short‐term – merging `haskell-updates` within the next few days – it seems fine for it to handle the merge conflict after running it again and then fix `cabal2nix` before the next round of Haskell updates.

One problem with the "solve conflict right before merge" approach is, that CI will not run properly on the haskell-updates branch until then. That's because CI depends on a "merge-commit" for most jobs, which is only available ... when the temporary merge is successful!

> I’m not sure I understand. The `haskell-updates` branch targets `staging`, and so when it’s due to be merged the person merging it can either push a cherry‐pick that removes the deprecated frameworks, negating the conflict with `staging`, or push a merge commit of the branch directly to `staging` that resolves the conflict, right?

See above, the intermediate state where a conflict is pending is problematic.

> (Usually we’d rebase for conflicts, but I can understand wanting to avoid that on a shared branch – though in this case it would only be done right before merge anyway.)

I don't think we'd rebase on branches like staging or staging-next either. haskell-updates can be considered the same.

> My understanding from discussing on Matrix prior to this is that the plan is to merge it on the Tuesday breaking changes deadline at the latest. That’s also the nominal deadline for getting this old Darwin pattern stuff into the aliases file, though, so you can see the issue here…

One possible solution to that: Merge the aliases into haskell-updates before? Then, they would essentially get in together.

> It seems like it’s just a question of whether I should have to block on `haskell-updates` or whether `haskell-updates` should have to block on resolving the conflict or updating `cabal2nix`.. I hope to put up the final PR – that would make using these frameworks in Nixpkgs an evaluation error – tonight or tomorrow if possible, so as far as timing goes it seems like the Darwin side will be ready to merge before Haskell.

We had 6 months of deprecation, as you have written earlier. Thus we did have plenty of time to fix cabal2nix in theory. I don't think you should be aware of cabal2nix carrying darwin-specific code - and I don't think haskell maintainers should be aware of darwin deprecations either. So why is this a problem now?

I think that's because the time between "removing this from all of nixpkgs" and "make this an eval error" is just way too short. Imho, the removal from nixpkgs (without error) should have happened fairly soon after deprecating. haskell-updates would have conflicted much earlier and everything would have fallen into place.

This is the only reasonable approach I can find to solve the above question and with this, I think the darwin-aliases should be blocked on haskell-updates / cabal2nix getting done first.
