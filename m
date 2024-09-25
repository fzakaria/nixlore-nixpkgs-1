From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] release-unfree: init
Date: Wed, 25 Sep 2024 09:13:56 +0000
Message-ID: <342529.c2373517235@nixpkgs.nixlore.dev>
In-Reply-To: <342529@nixpkgs.nixlore.dev>
References: <342529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342529#issuecomment-2373517235
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking back, I should have been better prepared. There are multiple threads of conversation I should have addressed head-on:

1. Is it legal? I'm not sure. IANAL. I don't think it's black and white. What counts as a binary distribution from a legal perspective could be different. From an intent perspective, Asperite wants to encourage users to use their distribution channels where the user is directed to pay for said software. This intent is already attacked by simplifying the source distribution trough our derivation code. We should come up with ways to make sure they are getting paid. Currently, all a user has to do is set NIXPKGS_ALLOW_UNFREE=1, and they can get Asperite without explicitly agreeing to their EULA.
2. Is it risky? Again, IANAL, but legal systems have different levels, and my understanding is that we are on the very lowest level. IF something happens, my understanding is that a lawyer would send us a cease-and-desist letter (send to admin@nix-community.org), we would disable the hydra build and flush the cache, and that's it. Also, if we are that afraid, we should review every package in nixpkgs very carefully because it could affect the main project then (and we have no GC capability there).
3. Is it worth doing? I believe it is worth stepping around the line because it gives us insight into parts of nixpkgs that are currently not exercised. And it can generate conversation on what belongs to nixpkgs (which I badly clipped sorry). I also see a future where we partner with some unfree vendors by showing the utility developing around our packaging. That being said, it doesn't mean we want to be permanently in this state. Either we split out the cache so it becomes private (but this requires more infra), or decide to go the unfree-redistributable route, but then I would like us to determine what to do with the unfree packages. But if we don't go down that route, the experiment gets clipped early, and we won't be able to find out.
4. Can this PR be included in nixpkgs? All the above is part of a deeper conversation. Do those all have to be resolved before this PR can be merged? Or can we agree that the risk is mainly on the nix-community project and, ultimately, our decision on whether it's worth taking the risk?

I prefer that we focus the conversation on (4) for this PR, but I would love to expand on all the other points as well, maybe in another place?
