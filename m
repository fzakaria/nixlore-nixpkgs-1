From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDenoPackage: init
Date: Sun, 17 Aug 2025 19:17:15 +0000
Message-ID: <419255.c3194597515@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255#issuecomment-3194597515
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 5k lines

I believe 1.2k is lockfile. The one rust crate has a very big lockfile, and the other lockfiles are from the various e2e tests.

> Extract the documentation as its own PR (as you suggested).

Can do. I don't see how it makes the review easier, since the amount of code doesn't change, but can do.

> Break the implementation into logical modules that can be tested and merged independently. (seems the architecture was planned in a modular manner after all)

Yes. That would make the review easier. Unit tests would be good in a couple of places.

How many separate PRs were you thinking of?

Too much splitting would probably create a bunch additional effort. I would like to find a good balance.

I would like to split the builder and the fetcher and build tests for the multiple scripts, so the "lockfile transformer", "fetcher" and the two "file transformers". The tests would test each of those as a blackbox and just look at input and output. That way we also get a sort of spec for the formats.

Then I would create the fetcher PR first, then the builder PR and lastly the docs PR.

Does that sound acceptable?

> Does this PR introduce two different lockfile transformers and two different fetchers?

No, i tried to implement an "import from lockfile" functionality, but ultimately it was infeasible.

> Why is the architecture document not part of this PR?

It is. The links I posted lead to the markdown files from the very branch this pr stems from.

I just used permalinks so they wouldn't break. That doesn't mean the files are not on this branch anymore.

> I find the build/eval-time line a bit confusing — though this may just be a matter of taste. Could you clarify how you see that boundary?

> What do you mean by “Nix realm”?

I talk about this differentiation, because  the build helper can not do any IFD. So I try to visualize what steps happen during the evaluation time of nix code (the nix realm) vs what happens inside a nix build container.

> What is common lockfile is that a custom format just for this pr

I believe I did not do a good job making that clear in the markdown files.

Yes. It is custom format. It stemmed from my effort generalizing build helper architecture. One point of it is, that we need to decouple the format that the fetcher consumes from deno's lockfile format. Since the latter is subject to change and we only want to break the fetcher as few times as possible, to avoid refetching.


> Some terms would benefit from clarity. I.e. dependency cache -> is this the deno cache

Fair.

Yes. I believe so

> You could make all term specific to your problem, language-package-manager -> deno. finding a generic abstraction for all problems of the same kind is not necessarily a concern for this pr.

Yes. I believe what is missing in the documentation, is how this particular build helper's architecture relates to the general one. I can add that.
