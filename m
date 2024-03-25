From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/attrsets: add mapCartesianProduct function
Date: Mon, 25 Mar 2024 18:17:12 +0000
Message-ID: <298680.c2018624427@nixpkgs.nixlore.dev>
In-Reply-To: <298680@nixpkgs.nixlore.dev>
References: <298680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298680#issuecomment-2018624427
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think I've ever seen this operation be called that? Transposing usually means diagonally mirroring a Matrix.

Oh I got the `transpose` function completely wrong, you're right it doesn't apply to this use case 😅 

Though, `sequence` is what it's called in functional languages like [Haskell](https://hackage.haskell.org/package/base-4.19.1.0/docs/Prelude.html#v:sequence) and [Scala](https://github.com/typelevel/cats/blob/3d3f63abe4fcf7d778c9eb3e695f361f72d24c2e/core/src/main/scala/cats/Traverse.scala#L106), e.g.

```haskell
λ sequence [[1,2,3],[4,5,6]]
[[1,4],[1,5],[1,6],[2,4],[2,5],[2,6],[3,4],[3,5],[3,6]]
```

It is more generic than this, but it results in the Cartesian product of every item when dealing with lists of lists.

> cartesianProductOfSets is a bit too long imo, I think we could shorten it to cartesianProduct though, otherwise it seems like a fitting name.

I agree. This would mean deprecating the existing `cartesianProductOfSets` for this new one, right?

> And then I thin mapCartesianProduct would be best because it's the same as map f . cartesianProduct a.

Definitely makes sense, would be happy to adjust to the suggested names, thanks for reviewing!
