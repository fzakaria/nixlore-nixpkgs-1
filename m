From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Thu, 04 Apr 2024 00:42:23 +0000
Message-ID: <293838.c2035871121@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2035871121
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@a-n-n-a-l-e-e, I'm not requiring a perfect first implementation.

The issue is that the scope increased from ‘add a field to `meta`’ to ‘add a field to `meta` and also create a new guarantee for `src` to evaluate successfully in more contexts’, and that second bit is harder and more error-prone. If we agree on the value of undertaking both parts, then making a mistake in the first attempt of the second part isn't a big deal—fix it and move on, as you say. But the mistake is *evidence* that the second part is harder, and that even if it looks like we get it right now, problems may arise again in the future (and that comment in the PR is evidence that we're expecting those problems—and that resolution mechanism (find the comment based on stack trace breadcrumbs) is not great!). And given that the second part is harder, I assert that it isn't worth it to attempt and we should take the scope of the work back to just the first part.

@lolbinarycat

> _most_ packages. the entire point of testing is to catch edge cases.

But you don't have to test what you don't implement! I'm really confused by our disagreement here. You want to change `src` and then test that the change is good; I want to refrain from changing `src` and then there's nothing to do or test.

> well guess what, i have immediate plans for other stuff i would like to do with it so... yeah it's more that nixos-search

How about discussing those plans then? That might convince me that implementing the feature the way you want is worth doing even if it involves changing the guarantees around `src`.

> as already noted, doing so results in massive performance penalties.

And that's much less of a big deal if it doesn't happen in the heart of Nixpkgs for everyone's evaluation.

> this is simply misrepresenting my intent. i already said there are other usecases. i would really appreciate if people would stop telling me what i want.

Sorry you're frustrated, but I'm going off of what you've said in this thread so far, and I think the above comment is the first time you're mentioning any other use cases in a non-hypothetical way.
