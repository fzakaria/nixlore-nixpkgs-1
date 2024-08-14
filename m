From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: add `definedOptionsOnly` option to `evalModules`
Date: Wed, 14 Aug 2024 14:55:27 +0000
Message-ID: <333799.c2289043027@nixpkgs.nixlore.dev>
In-Reply-To: <333799@nixpkgs.nixlore.dev>
References: <333799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333799#issuecomment-2289043027
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This definitely addresses a need, but also spends ~1.5% performance overhead\* we'll never get back. I think we could get a speedup instead!
>
> \* Estimating performance with OfBorg is dark magic, but I've already sold my soul so it's fine. When you open the Evaluation Performance Report commit status Details, you'll find the report, including a cpuTime measure. That one's noise. Instead, allocations are a decent proxy for performance, and far less noisy. In my experience, the module system system has about 5× the effect on a NixOS evaluation whereas OfBorg spends a lot of time in packages, hence 0.3% * 5 = 1.5%. Not huge by itself, but still something to try avoid, as more features will come along.

Thanks for the feedback and performance insight! Just so we're on the same page, due to lazy evaluation this performance hit is "opt-in", i.e. it only affects users who enable `definedOptionsOnly`, right?

> Relevant context:
>
> - This would be an alternate solution to #158598, without the performance benefit.
> - #257511 would be even simpler and faster, because when you're doing this, you're probably modeling a config file, and not doing a bunch of "programming" - two use cases, each with their own solution
>       that PR was too ambitious, trying to recover full submodule capabilities with its fix type; ignore that part; just record should be enough
>
> So basically what I'm getting at is to create a new type for this, which is similar to submodule, but without the fixpoint and function syntax, and designed to do pretty much exactly what you need.

Thanks for linking those, I had looked at them before opening this but I forgot to add them to the PR description! _(Now updated)._

The record type is interesting, but I don't think it fits my needs of not including nested undefined options, since IIUC it is a fairly simple (and flat) type.
EDIT: on closer inspection, I think it can work.

As for #158598 and #158594, this PR is definitely a solution to #158598, however I feel the approach suggested in #158594 is a little more complex and "long-term" feeling. While my implementation here is fairly simple and small in scope, the proposal (especially in [this comment](https://github.com/NixOS/nixpkgs/issues/158598#issuecomment-1054854982)) could be fairly wide-reaching and end up being a fairly large refactor.

I'll read over [your gist here](https://gist.github.com/roberth/940dff88ca5f5f95949dc309dbe60a65) a few times **after** I've posted this reply, as I've not yet fully absorbed it. I like the concept hinted at in the subheading _"minimod: A stripped down module system"_. Again, my first impressions are it'd be a potentially better, but far more involved solution than the one proposed here.

> This reminds me of the alternate solution, which is to filter out the undefined attributes at the last moment, ie not in the option `apply` but before generating the config file, e.g.
> 
> ```nix
> format.generate
>   "foo"
>   {}
>   (filterAttrs
>     (name: _: opt.settings.${name}.isDefined or true)
>     opt.settings.value)
> ```
> 
> Probably Nixpkgs has a good recursive example somewhere that supports "option trees", ie options declared in a nested attrset.

That's a clever approach, and I've contemplated taking an approach like this in the past. The big roadblock for me here is the "ancestor" attrs or undefined options potentially conflicting with empty freeform definitions.

E.g. if we have a freeform option with an undefined suboption `foo.bar.baz`, we might assume we can filter out the empty `foo.bar` attrset, _however_ we don't know if it has a freeform definition or not.

This is _essentially_ a slightly better implementation of what we're already doing in nixvim, which is have all sub-options default to null and then filter out `null` values and empty attrs before generating lua code. See the PR description for the downsides of this approach.
