From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nix.tests.compareEval
Date: Tue, 16 Apr 2024 14:59:42 +0000
Message-ID: <304332.c2059305352@nixpkgs.nixlore.dev>
In-Reply-To: <304332@nixpkgs.nixlore.dev>
References: <304332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304332#issuecomment-2059305352
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am sorry Robert, I do not know if this is a thing of having a bad day but I do not understand why your tone feels so negative to me.

> > be shared with the evaluation entrypoints for all of nixpkgs, cc @lilyinstarlight with whom we had discussions
> 
> I'm not always up to date with the Nixpkgs Architecture Team room, but did you share this project there? You could probably get some help that way.

And the fact that even me feels a bit offended about your response will definitely not give anyone the desire to venture in that room, it is a sad thing w.r.t. new contributors.

> The only goal for this PR is to test Nix; not Nixpkgs. The whole of Nixpkgs mostly only serves as test data here.

Sure, but we already have N evaluation mechanisms all around the ecosystem, if the aim is to spawn a new one without any aim to factor things in, I would believe that it is better off _outside of nixpkgs_.

> > shouldn't the evaluation machinery be generalized out of the test directory and be shared with the evaluation entrypoints for all of nixpkgs
> 
> I don't know. It would be nice to have an recognizable interface into this logic, so that Nix upstream can reuse it without it being broken every now and then. On the other hand, this stuff is rather ad hoc and not something I think people want to use, unless they're developing or maintaining Nix, or an alternate implementing like tvix, I suppose, so maybe it's not worth the effort of formalizing everything, and then having more inertia later. It's easy enough to adapt when something does change.

Almost everyone reinvents the need for evaluating completely all of nixpkgs attributes, sure, developers of Nix, the concept, needs it more than the others, but plenty of integrations in the ecosystem does it: OfBorg, documentation, etc.

I don't think there's any need to formalize everything, we already have the release.nix entrypoint and the hydraJobs stuff, it's undocumented and few people understand it. Having a better entrypoint just raise the bar.

So, I don't understand your objections at all.

> > Just to be sure, this idea of performing sharding has first surfaced in an Adam Joseph's PR
> 
> I didn't follow that project much, and I reusing that work didn't seem like a good idea because I'd have to communicate with a banned contributor, and I would rather familiarize myself with Nix's intricacies than his implementation's intricacies, because the prior provides a more valuable experience as a Nix maintainer, but to be honest I'm not sure if I even put that much thought into the decision to only look at merged work to build on. Maybe I was just dumb. I did this work 1.5 months ago, so please forgive me for having to reverse engineer my thought process. I only continued it this week because my nix-diff PR got merged. Diagnostics are pretty important, and I have a lot on my plate, so ended up waiting for that.

I don't know where did you get the information they were a banned contributor, but they are not.

On the rest, I fail to understand why you are opposing the two approaches. Most of the time, there's only one implementation, thus you can derive useful information from your implementation. In this case, someone else did the work and got an implementation close, I cannot fathom why someone would not look at it and see how they did things and compare the homeworks. I fail to see how the outcome of this process can be anything different from (a) providing more valuable experience as a Nix maintainer (b) providing more valuable experience on your own implementation.

> > think it's good to credit them somewhere in the file
> 
> I haven't used his unmerged work, and we don't normally credit the authors of the code we reuse. I guess I could mention it in a commit message, as prior art or something, but I don't even know what to say, except something "Thanks to Adam Joseph for figuring out all-attrs-eval-under-tryEval, which was a great starting point for producing a list of Nixpkgs attributes". (edit: [done](https://github.com/NixOS/nixpkgs/pull/304332/commits/901214fb18900ad8090e9e0657303645d3e75422))

I am quite surprised by this remark. This is all about respect. Nixpkgs is an immense community and people have trouble to get relevant people looking at their code, it's even worse when one of the said potential reviewers just end up doing their own thing and does not acknowledge the prior art. I don't think you need to say thanks, but at least, putting backpointers so that people can uncover the history makes sense to me.

(you don't even need to read the code if you don't want to, see last paragraph, but at least, let's just put a backpointer?)

I am a bit disturbed by the methodology you are hinting at and this reminds me of what some new Nix contributors conveyed to me in terms of how they felt when they tried to work on Nix: I do not think this is a good thing.

> > His (brilliant) idea was to accelerate further the evaluation of nixpkgs using sharding and GNU parallel, which was an implementation of nix-eval-jobs in pure Nix + 1 Bash utility.
> 
> GNU parallel is a pretty obvious choice for a shardable workload. Maybe it's brilliant; I haven't seen it.
> 
> Anyway, I think using separate derivations is sufficient. For what it's worth, it gives us distributed evaluation through remote builds; not just local parallelism.

Sure, though, the remote build protocol has its issues when it comes to distributing tasks and getting back'n'forth.

---

Anyway, my intention is not to block this PR but I still find myself quite weird about this interaction.
