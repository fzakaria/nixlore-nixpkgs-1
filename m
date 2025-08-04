From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Mon, 04 Aug 2025 17:17:36 +0000
Message-ID: <383165.c3151690776@nixpkgs.nixlore.dev>
In-Reply-To: <383165@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#issuecomment-3151690776
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Overall I'm unsure what to do. My inclination is that we can fix Hadrian to a point that it would do what we want in this case without [having to reimplement its installation logic ourselves](https://github.com/input-output-hk/haskell.nix/blob/8164414d493d4e3b95b39b0ec75518101336cac4/compiler/ghc/default.nix#L891-L911), but (even though I did start working on it) I don't know how hard it would be. I'm also concerned that upstream is not very interested in reviewing and merging such patches. Also, maybe [stable-haskell/ghc#34](https://github.com/stable-haskell/ghc/pull/34) will bail us out, but when?

While I appreciate you wanting to have a sane Hadrian build system, we also have to deal with reality. Even if it was possible to fix stuff upstream, this would still not help us with 9.6 and 9.8. To a certain degree, the job of Nixpkgs is to "take whatever upstream gives us and work with/around it". And this is what they gave us, so we have to accept that and deal with it. It's not pretty, but it's a fact.

If we can upstream changes to make this work nicely *down the road*, that would be great. But this should not stop us from proceeding here and now. If we need to implement hacks to make this work, we need to do that - we can't just keep this issue open for 1 1/2 years now and wait for it to magically resolve itself. This will never happen. Maybe for GHC 9.14 or something, but not for all the existing hadrian-based GHC versions.
