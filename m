From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules: make `apply` mergeable
Date: Fri, 24 May 2024 10:29:59 +0000
Message-ID: <301472.c2129197487@nixpkgs.nixlore.dev>
In-Reply-To: <301472@nixpkgs.nixlore.dev>
References: <301472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301472#issuecomment-2129197487
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atry 

> > you will have to figure out the numbers for your configuration somehow.
> 
> What does "have to" mean?
> 
>     1. This PR does not enforce the order number
> 
>     2. @roberth's proposal to enforce the order number does not help the typical use case, where the `apply` function is assumed commutative.

I was trying to illustrate why a composition of functions is not properly declarative, by showing workarounds. I don't think we need to go into much more detail here to see that the workarounds aren't great, but we could if you think we need to.

Crucially, it's important for the module system to provide sound abstractions that behave predictably, as much as possible. Every time we introduce a feature that's _not perfect, but helps a particular use case_, it will be used in cases where it's not needed, leading to annoyances and bugs. This in turn damages the reputation of the module system, making it seem unreliable.
Documentation can maybe mitigate this slightly, but not prevent this. It's self-defeating: _the module system is great, so how bad could this be? We barely use this new option anyway..._

> However, how would an enforced order number mitigate the unfortune? If we enforce the order number, what is the best practice to determine the order number?

It gives a user-visible clue as to what might be going on. I think it's a bit early to ask for best _practices_; I think something might emerge.
What I do know is that it will be unpleasant. The best way to avoid it is to just have a single definition, in which case you won't have to specify anything like `mkAfter`/`mkOrder`/etc.
That's not modular, but that's because the original problem statement (function composition) just does not have a modular solution.
