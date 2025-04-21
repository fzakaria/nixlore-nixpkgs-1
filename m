From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Partially revert "treewide: remove usage of deprecated apple_sdk framework stubs"
Date: Mon, 21 Apr 2025 19:22:04 +0000
Message-ID: <400565.c2819316935@nixpkgs.nixlore.dev>
In-Reply-To: <400565@nixpkgs.nixlore.dev>
References: <400565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400565#issuecomment-2819316935
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don’t think it makes sense to block a treewide clean‐up of stuff that’s been deprecated for six months on having to get a `cabal2nix` fix in and the `haskell-updates`branch merged.

I don't intend to block anything, but the process to change the auto-generated file this way is just not correct. Even if we get past the merge conflict, the problem is just moved: Running cabal2nix on the haskell-updates branch will automatically introduce those changes back in again.

Or put differently: You just can't expect a manual edit of this file to persist.

> That said, I’m happy to help the Haskell maintainers resolve any conflicts that result

The thing is, there is no conflict to resolve, really - at least right now. We automatically merge a merge-base of master/staging into haskell-updates. But this change is not on master, yet - thus we can't merge it in right now, so we can't resolve the conflict right now. But since the PR targets staging, we **are** blocked from merging. Quite unfortunate, but merging staging into haskell-updates will cause more harm than good, I fear.

There's just two ways of dealing with this:
- Revert here, fix in haskell-updates, merge haskell-updates, or
- Wait for the next staging-next cycle, then resolve conflicts (and then we're forced to deal with this on haskell-updates anyway)

So ultimately, the only questions here are:
1. When is the current haskell-updates ready to merge?
2. Can we fix this in cabal2nix before merge?

The answer to (2) is for sure "Yes", because we depend on an unstable cabal2nix version anyway and can pull in any change we make on that side really quickly.

My feeling for (1) is, that we are very close to merge and should aim for the next staging-next cycle. @maralorn @sternenseemann WDYT?

(The latter is the main reason why I bring this revert up, it feels like it will be blocking us from merging haskell-updates soon)

> and look into sending PRs to `cabal2nix` to prevent the problem reoccurring

Already did that in https://github.com/NixOS/cabal2nix/pull/654.

 > there are some other unfortunate things that should be fixed, like it using the `freeglut` package instead of `libglut`. Honestly though I am not sure why the overrides are split between `cabal2nix` and Nixpkgs; it’s quite annoying to deal with.

Yes, it is, we even have a TODO for it:

https://github.com/NixOS/cabal2nix/blob/9dacfdb1ddb22f8e24c984541724784016d5231b/cabal2nix/src/Distribution/Nixpkgs/Haskell/FromCabal/Name.hs#L18-L19
