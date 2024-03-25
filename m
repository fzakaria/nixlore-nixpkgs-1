From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/attrsets: add mapCartesianProduct function
Date: Mon, 25 Mar 2024 21:13:34 +0000
Message-ID: <298680.c2018928369@nixpkgs.nixlore.dev>
In-Reply-To: <298680@nixpkgs.nixlore.dev>
References: <298680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298680#issuecomment-2018928369
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though, `sequence` is what it's called in functional languages like [Haskell](https://hackage.haskell.org/package/base-4.19.1.0/docs/Prelude.html#v:sequence) and [Scala](https://github.com/typelevel/cats/blob/3d3f63abe4fcf7d778c9eb3e695f361f72d24c2e/core/src/main/scala/cats/Traverse.scala#L106), e.g.
> 
> ```haskell
> λ sequence [[1,2,3],[4,5,6]]
> [[1,4],[1,5],[1,6],[2,4],[2,5],[2,6],[3,4],[3,5],[3,6]]
> ```
> 
> It is more generic than this, but it results in the Cartesian product of every item when dealing with lists of lists.

I'd say that's half of a coincidence, because it relies on the `Applicative` instance (see the more generic [`sequenceA`](https://hackage.haskell.org/package/base-4.19.1.0/docs/Data-Traversable.html#v:sequenceA)) for lists to be the cartesian product, but there's also [another `Applicative` implementation](https://en.wikibooks.org/wiki/Haskell/Applicative_functors#ZipList) on lists that would make sense :D

> I agree. This would mean deprecating the existing `cartesianProductOfSets` for this new one, right?

Yeah I guess that would be best.
