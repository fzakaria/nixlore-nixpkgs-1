From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Tue, 23 Sep 2025 15:44:08 +0000
Message-ID: <330457.c3324579990@nixpkgs.nixlore.dev>
In-Reply-To: <330457@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#issuecomment-3324579990
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd really like to see this scenario covered by a test, both demonstrating the vulnerability using regular `fetchgit` commands and failing the build when using signature verification. That's probably a much more complex test than the existing fetchgit tests, but I think it'll be a really valuable demonstration of the attack vector and how this PR protects against it.

But would this be feasable in nix-only code? If I'm not missing something we'd be talking about spinning up a binary cache in a nixos-test. I'd love to see this demonstrated, but I'm not sure I'd be willing to go to such a length to do so.

> I also wonder if there's some sensible way to make it more obvious that `fetchgit { verifyTags = true; hash = <value>; ... }` _isn't_ a fixed output derivation. I think it's likely to be very surprising that `fetchgit` and its siblings go from always producing FODs to only sometimes producing FODs. I think that's where my confusion came from: I'm so used to that pattern generating a FOD that it hadn't occurred to me that it's doing something different here.
> I'm not desperately sold on the idea, or even sure it'd work at all, but that structure or something like it does at least make it more obvious that the signature-verified derivation isn't a FOD, it just depends on one.

I totally understand where the confusion comes from when discussing the technical details of the Pr, however I don't think this would be of any relevance to the user and it feels much more natural from a users perspective to have this included in the fetcher ([similar to the nix fetcher](https://nix.dev/manual/nix/2.25/language/builtins#builtins-fetchGit)), but I see that it puts some burden on the fetchers in form of added complexity.

Of course I also have the bias of not wishing to re-implement all this, but a year ago I did consciously decide to change the fetcher itself.

I guess in the end it also comes down to taste.

> > Because of link rot you can't rebuild nixpkgs without relying on the FODs stored in the cache (because the original sources got lost). However, for using those you wouldn't have to _trust_ the cache as FODs are content-addressed. In fact, when using a different store dir than `/nix/store` FODs can still be fetched from the cache while non-FODs will be rebuild.
>
> Right, I see. I'm not sure this is a model that's currently supported by Nix: I don't think you can use a cache for FODs while forcing anything that's not a FOD to be compiled locally.

Well, yes you can by changing the store directory. I was investigating this for some time but got stuck because I don't have the resources to bootstrap nixpkgs.

> I'm also not a fan of the assertion that "you can't rebuild nixpkgs without relying on the FODs stored in the cache". That's probably true if you consider the entirety of nixpkgs, but the solution to that IMO is fixing the linkrot, not relying on the binary cache, and I very much hope and expect that maintained packages have such problems fixed fairly rapidly. Fundamentally, the binary cache exists to speed up using Nixpkgs, and I'm not comfortable relying on it as a source code backup system.
>
> I've no problem with adding code here that would help resolve this concern, but I don't think it can be a motivator for bringing in these changes until and unless there's a mechanism for people to use a cache only for FODs.

I agree this isn't ideal nor this PRs primary aim, even though I may differ in the conclusion slightly ^^
