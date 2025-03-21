From: "malteneuss" <malteneuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: Stackage LTS 22 -> 23; ghc: 9.6.6 -> 9.8.4
Date: Fri, 21 Mar 2025 22:05:10 +0000
Message-ID: <371032.c2744555064@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032#issuecomment-2744555064
X-GitHub-Login: malteneuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann In recent months there was a lot of discussion about maintenance churn, stability and compatibility for GHC and libraries in the Haskell ecosystem, e.g. https://discourse.haskell.org/t/priorities-for-upcoming-ghc-releases/9605 and https://discourse.haskell.org/t/how-much-effort-does-backwards-compatibility-require-from-library-authors/11584, https://discourse.haskell.org/t/request-for-comment-cabal-freeze-doesnt-produce-a-lock-file/11374.

My impression is that stability and churn is even more challenging within Nixpkgs, e.g. in my experience there are
- lots of marked-broken packages
- manually using a newer than the default Nix GHC version -> even more broken packages
- overriding to use a newer library version than in Nixpkgs -> often doesn't compile or depends on a library that needs to be manually bumped and doesn't compile
- adding a library that is part of a stackage package set used by Nixpkgs ->  often doesn't compile or depends on a library that needs to be manually bumped and doesn't compile

How is your perspective and experience on that topic? What would need to change in the Haskell ecosystem to make the Haskell experience and Nix tooling smoother (like Rust)? If there's a better place to discuss this topic (e,g. in Discourse), please feel free to move the discussion there.
