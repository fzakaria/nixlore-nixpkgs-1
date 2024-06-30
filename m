From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: add `filterMap`
Date: Sun, 30 Jun 2024 13:31:28 +0000
Message-ID: <323549.r2150044812@nixpkgs.nixlore.dev>
In-Reply-To: <323549@nixpkgs.nixlore.dev>
References: <323549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323549#pullrequestreview-2150044812
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have multiple reasons not to want this function, but these can be mitigated and I believe the balance is in favor of having it.

I prefer to always use `concatMap` because then I can avoid thinking about the union type `b | null`, which is something I like to avoid because union types don't compose losslessly like sum types or tagged unions.
It's just a _slightly_ more widely applicable solution because of this.

I'd also like to keep the `lib` interface [small](https://wiki.haskell.org/Fairbairn_threshold), but I believe in this case the downside of "added noise" is offset by users simply finding *a* solution. We can also use its documentation to help them learn about `concatMap`.

So I think the mitigation here is to immediately offer `concatMap` as an alternative for use in generic code. For example:

`filterMap` is a convenience function that is less capable than `concatMap`; only use it if you know that `null` will never need to be returned as an item. This might not be knowable in generic code, in which case it is better to use `concatMap`.
