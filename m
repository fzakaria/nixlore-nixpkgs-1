From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: ignore empty `paths` derivations containing an empty file
Date: Tue, 17 Sep 2024 09:42:53 +0000
Message-ID: <325140.c2355073604@nixpkgs.nixlore.dev>
In-Reply-To: <325140@nixpkgs.nixlore.dev>
References: <325140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325140#issuecomment-2355073604
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe Nix should promote shifting the best practice from touch $out to mkdir $out to better express the intention of an "empty" derivation?

I don't have such a strong opinion about that since those are mostly testing derivations, i.e. these run a bunch of tests and the `touch $out` is basically the `exit 0` or whatever to tell Nix that the test is OK. No reason to put those into a `buildEnv` I'd argue.

OTOH I've heard the opinion that the store should allow directories only in the first place.

Anyways, if we go down that route this should be a conscious decision, so nothing that should contributors should be asked to do in random PR reviews.

> Unless you expect your stance to change, feel free to close this PR.

I'm afraid I don't.
I think I explained why sufficiently above.

> Or should we Cc:/ping more people in this conversation?

The thing is, `buildEnv` is hardly touched these days because it does what it does, so I'm not even sure who else to ping.
Feel free to ask more people who perhaps touched the code in the past, but my stance would be to close it.

> Thanks for all the insightful feedback.

Sure, you're welcome :)
