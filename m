From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Mon, 04 Aug 2025 16:19:38 +0000
Message-ID: <383165.r3082241641@nixpkgs.nixlore.dev>
In-Reply-To: <383165@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#pullrequestreview-3082241641
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the feeling this is the opposite direction of what we should be doing. This just adds onto the pile of dissatisfactory hacks which lets Hadrian dictate us its way of seeing things (just think of all the bits of logic in `common-hadrian.nix` that just try to reimplement what Hadrian decides on without our input). I think we should say that Nixpkgs has the right idea about cross and we should be aiming to make Hadrian see that.

I accept that there is a level of hackery involved with `pkgsStatic` and TemplateHaskell precisely because we need to execute host code on the build platform from Nixpkgs' point of view. In this sense this isn't that different from what used to happen, *but* this used to just work with GHC < 9.6 without adding a pile of logic that subverts normal Nixpkgs cross logic.

From my point of view, `canExecute` should never inform our view of cross or not: This should always be `!=` and we shouldn't start rolling back things with un-prefixed cross compilers. Much rather, `canExecute` reveals extra things we happen to be able to do which don't fundamentally change things, e.g. we can run tests or under these circumstances GHC can do TH.

Overall I'm unsure what to do. My inclination is that we can fix Hadrian to a point that it would do what we want in this case without [having to reimplement its installation logic ourselves](https://github.com/input-output-hk/haskell.nix/blob/8164414d493d4e3b95b39b0ec75518101336cac4/compiler/ghc/default.nix#L891-L911), but (even though I did start working on it) I don't know how hard it would be. I'm also concerned that upstream is not very interested in reviewing and merging such patches. Also, maybe https://github.com/stable-haskell/ghc/pull/34 will bail us out, but when?
