From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/forgejo: refactor secrets, add `cfg.secrets`, forgejo: build `environment-to-ini`, nixos/tests/forgejo: test `cfg.secrets` using /metrics endpoint
Date: Tue, 28 May 2024 20:51:15 +0000
Message-ID: <312523.c2136083572@nixpkgs.nixlore.dev>
In-Reply-To: <312523@nixpkgs.nixlore.dev>
References: <312523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312523#issuecomment-2136083572
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is notable enough to warrant an entry in the release notes.
> 
> Might also be a good idea to set the defaults in `options` rather than `config`, or at least document them so users don't have to dig through the source to see them.

I would prefer to do that in a follow-up PR instead.

I have a proof of concept in my worktree locally that moves the automatically bootstrapped secrets from `config` to `options`, making them easier to discover, as requested.
It also adds another `secretsBootstrap` (boolean) option to disable the bootstrapping entirely.

That diff is, however, relatively big and somewhat opinionated (in the way that it tries to define all values once, instead of repeating them all over the place, at the expense of making it more difficult to follow, at first).

I expect it to take multiple review rounds, and we may even opt to use a completely different implementation (e.g. that repeats itself) altogether.

As such, I would like to get this PR here reviewed and merged first, before opening another one which further improves this.
Just so the diff doesn't get too big and the changes to controversial, which would make this PR unnecessarily difficult and depending on who you ask impossible to review.

Would love to hear your release note entry suggestion though, if you happen to have anything at hand right now :)
If you don't, that's fine, I'll try to come up with one over the next few days.
I agree that this should probably be part of the release notes, and we should probably do that in this PR here, instead of the follow-up one.
