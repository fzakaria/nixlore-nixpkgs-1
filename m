From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: Stackage LTS 22 -> 23; ghc: 9.6.6 -> 9.8.4
Date: Fri, 28 Mar 2025 15:15:55 +0000
Message-ID: <371032.c2761664731@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032#issuecomment-2761664731
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In recent months there was a lot of discussion about maintenance churn, stability and compatibility for GHC and libraries in the Haskell ecosystem, e.g. https://discourse.haskell.org/t/priorities-for-upcoming-ghc-releases/9605 and https://discourse.haskell.org/t/how-much-effort-does-backwards-compatibility-require-from-library-authors/11584, https://discourse.haskell.org/t/request-for-comment-cabal-freeze-doesnt-produce-a-lock-file/11374.
> 
> My impression is that stability and churn is even more challenging within Nixpkgs, e.g. in my experience there are
> 
>     * lots of marked-broken packages
> 
>     * manually using a newer than the default Nix GHC version -> even more broken packages
> 
>     * overriding to use a newer library version than in Nixpkgs -> often doesn't compile or depends on a library that needs to be manually bumped and doesn't compile
> 
>     * adding a library that is part of a stackage package set used by Nixpkgs ->  often doesn't compile or depends on a library that needs to be manually bumped and doesn't compile
> 
> 
> How is your perspective and experience on that topic? What would need to change in the Haskell ecosystem to make the Haskell experience and Nix tooling smoother (like Rust)? If there's a better place to discuss this topic (e,g. in Discourse), please feel free to move the discussion there.

This is a very recurring topic and the tradeoffs are complex. I would gladly discuss this at length with a cold beverage, but I will try to make a few points here:

Your observations are factually correct (although I expect there is a negation missing in your last bullet.) The question is how bad this is. It does not seem like a sensible expectation that all of hackage just builds automatically in nixpkgs. No other ecosystem succeeds in that as far as I can tell. I like to look at the numbers. hackage: 16k, stackage: 3k, nixpkgs 6k packages building. That looks quite impressive to me considering our low number of maintainers.

That being said of course things could be improved much. Let me give you my two biggest wishes:
* My dream would be that as many package authors as possible would strive to always be compatible with stackage (ideally nigthly and LTS) or better yet bring their packages into stackage. stackage is awesome, without it the work in nixpkgs would be much more work and the community should embrace it. That is my compatibility guide line and its what is necessary to automatically have your package build in nixpkgs.
* In nixpkgs there should be better support for alternative, auto-generated non stackage based build plans, like in haskell.nix or other language frameworks. Primarily as a convenience for users, not so much for packaging inside nixpkgs. haskell.nix has demonstrated that this is possible, so the ecosystem provides everything we need. This is just a question of doing the work with no one particular looking willing to do it. But it would mean being less dependent on package authors following the above rule.
