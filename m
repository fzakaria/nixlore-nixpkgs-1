From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Single package fixpoint step 2: introduce `mkPackage`
Date: Sun, 09 Jun 2024 23:46:41 +0000
Message-ID: <296769.c2156881477@nixpkgs.nixlore.dev>
In-Reply-To: <296769@nixpkgs.nixlore.dev>
References: <296769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296769#issuecomment-2156881477
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> merging speed issue faster

Something like [this](https://gist.github.com/roberth/940dff88ca5f5f95949dc309dbe60a65#file-minimod-nix-L126) is probably half way in terms of performance between the module system and hand-coded merging (as we do with `overrideAttrs` etc).

We could go faster by removing the priorities, or slower by always checking the value. To really go faster though, I think we need a `builtins.zipAttrsWith'` that doesn't perform a Nix function call when there's only a single value.

To bring this closer, we could make a gradual change to `encapsulate`. Instead of
`{ extend = f: encapsulate (extends f layerZero); }` in `encapsulate`, we could do something more general, perhaps turning the hardcoded `lib.extends` into a parameter; `{ extend = x: encapsulate extender (extender layerZero x); }`, where `x` could be `lib.extends` or something that helps with merging. Or `{ extend = x: encapsulate ((fixed.extender or extends) layerZero x); }`, adding no memory cost in the default case where it's just `extends`.
A potential limitation of this approach is that it potentially requires reassembling the typing metadata for every instance, while it would be preferable to only assemble, say, an attrset of merge functions only once per language specific build helper (ie one of the `generic-builder.nix`-es).

Meanwhile @nbp is working on a proposal (in his free time, afaik) to make deep overrides easier to write, which _might_ also run faster in the evaluator just by virtue of being interpreted more directly instead of a bunch of function calls with all the Nix function bells and whistles. Idk, maybe we should get someone from SpiderMonkey on Nix ;)
