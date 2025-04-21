From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Partially revert "treewide: remove usage of deprecated apple_sdk framework stubs"
Date: Mon, 21 Apr 2025 19:38:13 +0000
Message-ID: <400565.c2819344164@nixpkgs.nixlore.dev>
In-Reply-To: <400565@nixpkgs.nixlore.dev>
References: <400565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400565#issuecomment-2819344164
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't intend to block anything, but the process to change the auto-generated file this way is just not correct. Even if we get past the merge conflict, the problem is just moved: Running cabal2nix on the haskell-updates branch will automatically introduce those changes back in again.
> 
> Or put differently: You just can't expect a manual edit of this file to persist.

I understand that, but I think the question is whose problem that is. In this case, the changes were made with a one‐off treewide script and pretty extensively verified to not cause any substantive change. Do we have to make sure every automated treewide has an extensive list of generated files and then block merging them on adjusting every program used to generate them? Compare the introduction of mandatory `nixfmt` checks: it was deliberately decided to not exclude generated Nix files and to treat unformatted output in generated files as bugs in the generators.

While being able to run `cabal2nix` and have it output correct things is of course critical and so it needs fixing there, it’s not something we run in CI on a purely automated basis, to my understanding. If we’re talking about the short‐term – merging `haskell-updates` within the next few days – it seems fine for it to handle the merge conflict after running it again and then fix `cabal2nix` before the next round of Haskell updates. That’s what makes the most sense to me, as the division of responsibilities is clear: treewide deprecations need to handle all in‐tree users and not break the channel, but the maintainers of Nix code generation tools need to handle keeping up with changes in Nixpkgs. Since there is manual labour involved in running a `haskell-updates` cycle and merging it into `staging` anyway, it seems okay to spend a couple minutes addressing the merge conflict here for now.

> The thing is, there is no conflict to resolve, really - at least right now. We automatically merge a merge-base of master/staging into haskell-updates. But this change is not on master, yet - thus we can't merge it in right now, so we can't resolve the conflict right now. But since the PR targets staging, we **are** blocked from merging. Quite unfortunate, but merging staging into haskell-updates will cause more harm than good, I fear.
> 
> There's just two ways of dealing with this:
> 
> * Revert here, fix in haskell-updates, merge haskell-updates, or
> * Wait for the next staging-next cycle, then resolve conflicts (and then we're forced to deal with this on haskell-updates anyway)

I’m not sure I understand. The `haskell-updates` branch targets `staging`, and so when it’s due to be merged the person merging it can either push a cherry‐pick that removes the deprecated frameworks, negating the conflict with `staging`, or  push a merge commit of the branch directly to `staging` that resolves the conflict, right? (Usually we’d rebase for conflicts, but I can understand wanting to avoid that on a shared branch – though in this case it would only be done right before merge anyway.)

Though even just merging `staging` in to `haskell-updates` right before merge seems fine to me, since it will land on `staging` anyway.

> My feeling for (1) is, that we are very close to merge and should aim for the next staging-next cycle. @maralorn @sternenseemann WDYT?
> 
> (The latter is the main reason why I bring this revert up, it feels like it will be blocking us from merging haskell-updates soon)

My understanding from discussing on Matrix prior to this is that the plan is to merge it on the Tuesday breaking changes deadline at the latest. That’s also the nominal deadline for getting this old Darwin pattern stuff into the aliases file, though, so you can see the issue here…

It seems like it’s just a question of whether I should have to block on `haskell-updates` or whether `haskell-updates` should have to block on resolving the conflict or updating `cabal2nix`.. I hope to put up the final PR – that would make using these frameworks in Nixpkgs an evaluation error – tonight or tomorrow if possible, so as far as timing goes it seems like the Darwin side will be ready to merge before Haskell.

> Already did that in [NixOS/cabal2nix#654](https://github.com/NixOS/cabal2nix/pull/654).

Thanks!
