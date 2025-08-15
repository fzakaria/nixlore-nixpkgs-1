From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Fri, 15 Aug 2025 09:58:07 +0000
Message-ID: <391544.c3191139661@nixpkgs.nixlore.dev>
In-Reply-To: <391544@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#issuecomment-3191139661
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm still worried about `check` or `headError` not being called as is needed.
> 
>     * It wasn't part of our original draft implementation
> 
>     * The test suite needs to cover multiple combinations in a Cartesian product of
>       
>       * outer call is
>         
>         * v1
>         * v2
>       * outer type is
>         
>         * attrsOf
>         * listOf
>         * submodule
>         * ...
>       * inner type supports
>         
>         * v1
>         * both
> 
> 
> I can't easily tell whether that's all covered

Hm... we'd need some custom test framework to test these combinations :thinking:
To eliminate possible breakages i manually run: 

```nix
(old) evalModules;
(new) types;
```

And the other way around as described in the PR description. However i couldn't get this to work with our CI.
Maybe this would be required to ensure backwards compat to the branch of point? Though it would require a completely new test setup that allows testing lib for cross compatibility in general.
Say: use a nested type from commit X in a submodule type from commit Y. and the other way around, this might be more common in the wild than we think.

We dont have the testing infrastructure yet to test this. If you prefer i could do either:
 
- A: Test setup to run manually ( i.e. preferably a test suite in nix-unit that you can also execute)
- B: CI tests to ensure we always stay compatible with the parent of the PR commit. Would be more effort to integrate with nixpkgs ci; not sure if worth it. but maybe required for long term stability ?

@infinisil @roberth tell me what you prefer or what you think is necessary.

Thinking for myself i think going for B is the correct thing to do... 
Though it requires inventing a new way of testing lib
