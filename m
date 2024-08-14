From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: add `definedOptionsOnly` option to `evalModules`
Date: Wed, 14 Aug 2024 14:26:27 +0000
Message-ID: <333799.c2288933121@nixpkgs.nixlore.dev>
In-Reply-To: <333799@nixpkgs.nixlore.dev>
References: <333799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333799#issuecomment-2288933121
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This definitely addresses a need, but also spends ~1.5% performance overhead* we'll never get back. I think we could get a speedup instead!

Relevant context:

- This would be an alternate solution to #158598, without the performance benefit.
- https://github.com/NixOS/nixpkgs/pull/257511 would be even simpler and faster, because when you're doing this, you're probably modeling a config file, and not doing a bunch of "programming" - two use cases, each with their own solution
  - that PR was too ambitious, trying to recover full submodule capabilities with its `fix` type; ignore that part; just `record` should be enough

So basically what I'm getting at is to create a new type for this, which is similar to `submodule`, but without the fixpoint and function syntax, and designed to do pretty much exactly what you need.
Fast is what you get by getting rid of things, and by avoiding submodule you get to do that, while also keeping submodule itself _comparatively_ simple (well, comparing against current `submodule`; not against a `types.record` of course).

You won't lose all "fixpoint" functionality, because these `records` will still tend to end up in the options of modules (or submodules; same). So you still get to reference them, but it will be `settings.foo = config.settings.bar;` instead of `settings = {config,...}: { foo = config.bar; }`, but that pattern is quite rare anyway.

That said, any time you have a conditional attribute, the condition will have to be computable without accessing the attrset it contributes to, which is something you never have to worry about with non-freeformType modules.

This reminds me of the alternate solution, which is to filter out the undefined attributes at the last moment, ie not in the option `apply` but before generating the config file, e.g.

```nix
format.generate
  "foo"
  {}
  (filterAttrs
    (name: _: opt.settings.${name}.isDefined or true)
    opt.settings.value)
```

Probably Nixpkgs has a good recursive example somewhere that supports "option trees", ie options declared in a nested attrset.

\* Estimating performance with OfBorg is dark magic, but I've already sold my soul so it's fine. When you open the Evaluation Performance Report commit status Details, you'll find the report, including a cpuTime measure. That one's noise. Instead, allocations are a decent proxy for performance, and far less noisy. In my experience, the module system system has about 5× the effect on a NixOS evaluation whereas OfBorg spends a lot of time in packages, hence 0.3% * 5 = 1.5%. Not huge by itself, but still something to try avoid, as more features will come along.
