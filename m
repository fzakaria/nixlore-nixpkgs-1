From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Partially revert "treewide: remove usage of deprecated apple_sdk framework stubs"
Date: Mon, 21 Apr 2025 21:39:55 +0000
Message-ID: <400565.c2819558833@nixpkgs.nixlore.dev>
In-Reply-To: <400565@nixpkgs.nixlore.dev>
References: <400565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400565#issuecomment-2819558833
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not saying this is your problem to fix, far from it - that's why I immediately put up a PR for cabal2nix as well. For me, the best solution would be that all nixpkgs-specific things are maintained in the nixpkgs repo and not in the cabal2nix repo. In that case, the current situation would have not come up at all. But the way there is not easy.

I agree.

> > If we’re talking about the short‐term – merging `haskell-updates` within the next few days – it seems fine for it to handle the merge conflict after running it again and then fix `cabal2nix` before the next round of Haskell updates.
> 
> One problem with the "solve conflict right before merge" approach is, that CI will not run properly on the haskell-updates branch until then. That's because CI depends on a "merge-commit" for most jobs, which is only available ... when the temporary merge is successful!
> 
> > I’m not sure I understand. The `haskell-updates` branch targets `staging`, and so when it’s due to be merged the person merging it can either push a cherry‐pick that removes the deprecated frameworks, negating the conflict with `staging`, or push a merge commit of the branch directly to `staging` that resolves the conflict, right?
> 
> See above, the intermediate state where a conflict is pending is problematic.

Fair enough about CI. But like I said, you can just drop the problematic dependencies on the `haskell-updates` side too, as a partial cherry‐pick of the treewide. Then the conflict goes away. That doesn’t require a merge in either direction. That seems like an acceptable approach to me; the only cost imposed is that, absent a fix to `cabal2nix`, you have to do it again when `cabal2nix` clobbers it, which I assume isn’t going to happen many times before the merge. (Anyway, it does have its own Hydra jobset, so it gets more coverage than the average PR’s CI regardless.)

> We had 6 months of deprecation, as you have written earlier. Thus we did have plenty of time to fix cabal2nix in theory. I don't think you should be aware of cabal2nix carrying darwin-specific code - and I don't think haskell maintainers should be aware of darwin deprecations either. So why is this a problem now?
> 
> I think that's because the time between "removing this from all of nixpkgs" and "make this an eval error" is just way too short. Imho, the removal from nixpkgs (without error) should have happened fairly soon after deprecating. haskell-updates would have conflicted much earlier and everything would have fallen into place.
> 
> This is the only reasonable approach I can find to solve the above question and with this, I think the darwin-aliases should be blocked on haskell-updates / cabal2nix getting done first.

We intended to do the treewide clean‐up around or before the release of 24.11, but Randy and I have both been very busy with life and @booxter ended up handling the bulk of it. I don’t think that it makes sense to leave time between cleaning up in‐tree uses and moving things to aliases or adding warnings; deprecation periods are for downstream users, but removing all uses of a problematic pattern and ensuring it can’t reappear in Nixpkgs is the correct thing to do, and indeed this usually happens atomically rather than over the course of a couple days as happened here. Otherwise the patterns will just creep back in (say, via automated generators…). The approach you suggest doesn’t seem to line up with my understanding of common Nixpkgs practice and it’s not clear to me how it’d improve things, since there would be nothing stopping a problematic reference creeping in later (with no CI error to prevent it) and having to be removed right before adding the warning anyway.
