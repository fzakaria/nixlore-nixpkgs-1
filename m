From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: handle duplicate grammars
Date: Sun, 08 Sep 2024 19:29:05 +0000
Message-ID: <339076.c2336797686@nixpkgs.nixlore.dev>
In-Reply-To: <339076@nixpkgs.nixlore.dev>
References: <339076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339076#issuecomment-2336797686
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also really dont think this is necessary. Users who care which version is added can add whatever grammars they want via `withPlugins` they dont need to use `withAllGrammars` to do so. They already have access to the list that would have been added, and the `withPlugins` method they would have been added to. They can filter that list however they want, or add them individually.

```nix
  # If users want complete control, they can filter this list
  pkgs.vimPlugins.nvim-treesitter.withPlugins (plugins:
    builtins.filter (e: e.meta.name != "norg-grammar-0.20.4") pkgs.vimPlugins.nvim-treesitter.allGrammars
  )
  # All withAllGrammars does is call withPlugins (_: allGrammars)
  # the above is thus equivalent to the proposed
  # pkgs.vimPlugins.nvim-treesitter.withAllGrammars.filterOutGrammars (e: e.meta.name == "norg-grammar-0.20.4")
  # but without messing up the experience for users who dont care
```

All this is doing that couldnt be done before is adding build failures to random people who just wanted to not think about it and do `withAllGrammars`. `withAllGrammars` is for that kind of person, not the kind that wants control over exactly which ones are added.

THAT is why I am so ok with `ln -sf` for `withAllGrammars`. It is _trivial_ for users to add equivalent filtering like this themselves.

We dont need to do it for them, and if we do offer such a mechanism, it should be separate from `withAllGrammars` rather than a requirement for using `withAllGrammars`. `withAllGrammars` is an option that only makes sense if it "just works", it is not for those who want deep control over what all is being added, there are already easy to use methods for that usecase

---

#### if we really want to:

I am ok with `withPlugins` throwing on duplicates, but I am not ok with `withAllGrammars` throwing on duplicates. But currently, `withAllGrammars` just calls `withPlugins (_: allGrammars)` so unless that were changed we cant do that.

We could:

1. separate the implementations of `withAllGrammars` and `withPlugins` to make withAllGrammars `ln -sf` and make `withPlugins` throw on duplicates.

2. Or we could leave it as `ln -sf` in the interest of not duplicating logic.

I honestly dont really care which but the extra transparency when using `withPlugins` about these duplicates could be a good thing, so thats a definite positive of option 1.

Throwing on duplicates in `withAllGrammars` in _any_ situation is not good though. So if we wish to inform users of duplicates in `withPlugins`, we have to separate the implementations of the two.

Also, because `withAllGrammars` can sometimes have the entire set duplicated not just a couple, we cant really even `builtins.trace` about them in `withAllGrammars` without creating an obnoxious spam for some users
