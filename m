From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nix.tests.compareEval
Date: Tue, 16 Apr 2024 12:45:33 +0000
Message-ID: <304332.c2059007439@nixpkgs.nixlore.dev>
In-Reply-To: <304332@nixpkgs.nixlore.dev>
References: <304332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304332#issuecomment-2059007439
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only goal for this PR is to test Nix; not Nixpkgs. The whole of Nixpkgs mostly only serves as test data here.

> shouldn't the evaluation machinery be generalized out of the test directory and be shared with the evaluation entrypoints for all of nixpkgs

I don't know. It would be nice to have an recognizable interface into this logic, so that Nix upstream can reuse it without it being broken every now and then.
On the other hand, this stuff is rather ad hoc and not something I think people want to use, unless they're developing or maintaining Nix, or an alternate implementing like tvix, I suppose, so maybe it's not worth the effort of formalizing everything, and then having more inertia later. It's easy enough to adapt when something does change.


> be shared with the evaluation entrypoints for all of nixpkgs, cc @lilyinstarlight with whom we had discussions

I'm not always up to date with the Nixpkgs Architecture Team room, but did you share this project there? You could probably get some help that way.



> Just to be sure, this idea of performing sharding has first surfaced in an Adam Joseph's PR

I didn't follow that project much, and I reusing that work didn't seem like a good idea because ~I'd have to communicate with a banned contributor~ EDIT: oh my oh my, I've made a terrible mistake by misremembering why he closed his PRs. He only **took a break**!, and I would rather familiarize myself with Nix's intricacies than his implementation's intricacies, because the prior provides a more valuable experience as a Nix maintainer, but to be honest I'm not sure if I even put that much thought into the decision to only look at merged work to build on. Maybe I was just dumb. I did this work 1.5 months ago, so please forgive me for having to reverse engineer my thought process. I only continued it this week because my nix-diff PR got merged. Diagnostics are pretty important, and I have a lot on my plate, so ended up waiting for that.


> think it's good to credit them somewhere in the file

I haven't used his unmerged work, and we don't normally credit the authors of the code we reuse. I guess I could mention it in a commit message, as prior art or something, but I don't even know what to say, except something "Thanks to Adam Joseph for figuring out all-attrs-eval-under-tryEval, which was a great starting point for producing a list of Nixpkgs attributes". (edit: [done](https://github.com/NixOS/nixpkgs/pull/304332/commits/901214fb18900ad8090e9e0657303645d3e75422))



> His (brilliant) idea was to accelerate further the evaluation of nixpkgs using sharding and GNU parallel, which was an implementation of nix-eval-jobs in pure Nix + 1 Bash utility.

GNU parallel is a pretty obvious choice for a shardable workload. Maybe it's brilliant; I haven't seen it.

Anyway, I think using separate derivations is sufficient. For what it's worth, it gives us distributed evaluation through remote builds; not just local parallelism.
